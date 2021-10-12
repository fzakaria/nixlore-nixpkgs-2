From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: fix cross-compile
Date: Tue, 12 Oct 2021 18:26:25 +0000
Message-ID: <141028.rc727389823@nixpkgs.nixlore.dev>
In-Reply-To: <141028.patch.2fd8d5786d79@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev> <141028.patch.2fd8d5786d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028#discussion_r727389823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,11 +1,16 @@
> [...]
> -  buildInputs = [ perl ];
> -  preConfigure = "patchShebangs .";
> +  nativeBuildInputs = [ perl ];
> +  buildInputs = [ perl bash ];
> +  strictDeps = true;
> +  preConfigure = "patchShebangs --build configure";
> +  configureFlags = [ "--shell=${bash}/bin/bash" "--yes" ];
> +  configurePlatforms = [];

```suggestion
```
