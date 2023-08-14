From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdvi: init at 0.14
Date: Mon, 14 Aug 2023 19:13:49 +0000
Message-ID: <236518.rc1293868965@nixpkgs.nixlore.dev>
In-Reply-To: <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
References: <236518@nixpkgs.nixlore.dev> <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236518#discussion_r1293868965
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/catdvi/default.nix b/pkgs/tools/typesetting/tex/catdvi/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    texlive.bin.core
> +    texlive.bin.core.dev
> +  ];
> +
> +  buildInputs = [
> +    tex
> +  ];
> +

```suggestion
passthru.tlDeps = with texlive; [ kpathsea ];
passthru.tlType = "bin";
```
Then one must run `texlive.combine { inherit (texlive) scheme-small; inherit catdvi; }` to get a working catdvi. This is probably the only workable way of running programs compiled against kpathsea.
