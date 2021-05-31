From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edwin: init at 0.52
Date: Mon, 31 May 2021 18:55:04 +0000
Message-ID: <125091.rc642640043@nixpkgs.nixlore.dev>
In-Reply-To: <125091.patch.ae0a3fb42ca9@nixpkgs.nixlore.dev>
References: <125091@nixpkgs.nixlore.dev> <125091.patch.ae0a3fb42ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125091#discussion_r642640043
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/edwin/default.nix b/pkgs/data/fonts/edwin/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  recursiveHash = true;
> +
> +  sha256 = "sha256-e0ADK72ECl+QMvLWtFJfeHBmuEwzr9M+Kqvkd5Z2mmo=";
> +
> +  postFetch = ''
> +    tar xzf $downloadedFile
> +    mkdir -p $out/share/fonts/opentype
> +    install Edwin-${version}/*.otf $out/share/fonts/opentype

```suggestion
    install -D Edwin-${version}/*.otf $out/share/fonts/opentype
```
