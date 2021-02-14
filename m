From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: add man page documentation ports
Date: Sun, 14 Feb 2021 17:33:36 +0000
Message-ID: <113118.rc575839626@nixpkgs.nixlore.dev>
In-Reply-To: <113118.patch.b4d49e83a4a0@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev> <113118.patch.b4d49e83a4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118#discussion_r575839626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/skaware/build-skaware-man-pages.nix b/pkgs/build-support/skaware/build-skaware-man-pages.nix
> @@ -0,0 +1,51 @@
> [...]
> +  makeFlags = [
> +    "MANPATH=${manDir}"
> +  ];
> +
> +  dontBuild = true;
> +
> +  preInstall = lib.concatMapStringsSep "\n"
> +    (section: ''mkdir -p "${manDir}/man${builtins.toString section}"'')

```suggestion
    (section: "mkdir -p \"${manDir}/man${builtins.toString section}\"")
```
