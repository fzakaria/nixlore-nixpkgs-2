From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renameutils: fix package on darwin
Date: Sat, 12 Nov 2022 19:27:52 +0000
Message-ID: <195807.rc1020797183@nixpkgs.nixlore.dev>
In-Reply-To: <195807.patch.e94459bd94ca@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev> <195807.patch.e94459bd94ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807#discussion_r1020797183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/renameutils/default.nix b/pkgs/tools/misc/renameutils/default.nix
> @@ -11,7 +11,23 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [ ./install-exec.patch ];
>  
> +  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    export ac_cv_func_lstat64=no
> +  '';
> +
>    nativeBuildInputs = [ readline ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ coreutils ];

```suggestion
```
This won't do anything if coreutils is only used in postPatch
