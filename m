From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 16:26:22 +0000
Message-ID: <115197.rc588441484@nixpkgs.nixlore.dev>
In-Reply-To: <115197.patch.57312f14e9dd@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.patch.57312f14e9dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588441484
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -94,6 +94,6 @@ in stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ knedlsepp tfmoraes lheckemann ];
>      platforms = with platforms; unix;
>      # /nix/store/xxxxxxx-apple-framework-Security/Library/Frameworks/Security.framework/Headers/Authorization.h:192:7: error: variably modified 'bytes' at file scope
> -    broken = if stdenv.isDarwin && (majorVersion == 7 || majorVersion == 8) then true else false;
> +    broken = if stdenv.isDarwin && (lib.versions.major majorVersion == "7" || lib.versions.major majorVersion == "8") then true else false;

```suggestion
    broken = stdenv.isDarwin && (lib.versions.major majorVersion == "7" || lib.versions.major majorVersion == "8");
```
Redundant `if`.
