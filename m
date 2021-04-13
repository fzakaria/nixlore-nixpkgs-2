From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 17:47:36 +0000
Message-ID: <119351.rc612656951@nixpkgs.nixlore.dev>
In-Reply-To: <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612656951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      for binary in ${ builtins.concatStringsSep " " binaries }; do
> +        patchelf \
> +          --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +          --set-rpath ${libPath}:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"} \

```suggestion
          --set-rpath ${libPath}:${stdenv.cc.cc.lib}/lib${lib.optionalString stdenv.is64bit "64"} \
```
