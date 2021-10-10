From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycorrhiza: init at 1.5.0
Date: Sun, 10 Oct 2021 14:57:38 +0000
Message-ID: <141174.rc725652083@nixpkgs.nixlore.dev>
In-Reply-To: <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
References: <141174@nixpkgs.nixlore.dev> <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141174#discussion_r725652083
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mycorrhiza/default.nix b/pkgs/servers/mycorrhiza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    wrapProgram $out/bin/mycorrhiza \
> +      --set PATH /bin:${lib.makeBinPath [ git ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Filesystem and git-based wiki engine written in Go using mycomarkup as its primary markup language";
> +    homepage = "https://github.com/bouncepaw/mycorrhiza";
> +    license = licenses.agpl3;

Looks like `AGPL3`.

```suggestion
    license = licenses.agpl3Only;
```
