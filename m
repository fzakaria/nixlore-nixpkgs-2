From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Mon, 11 Apr 2022 22:01:52 +0000
Message-ID: <166879.rc847770172@nixpkgs.nixlore.dev>
In-Reply-To: <166879.patch.4db867f5efd0@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.patch.4db867f5efd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r847770172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -36,6 +37,29 @@ stdenv.mkDerivation rec {
> [...]
> +  #
> +  preConfigure = if stdenv.buildPlatform == stdenv.targetPlatform
> +                 then null
> +                 else ''
> +                 substituteInPlace m4/libtool.m4     --replace "/usr/bin/file" "${buildPackages.file}/bin/file"
> +                 substituteInPlace configure         --replace "/usr/bin/file" "${buildPackages.file}/bin/file"
> +                 substituteInPlace libltdl/configure --replace "/usr/bin/file" "${buildPackages.file}/bin/file"
> +                 '';

```suggestion
  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.targetPlatform) ''
    for file in configure libltdl/configure m4/libtool.m4; do
      substituteInPlace $file  --replace "/usr/bin/file" "${buildPackages.file}/bin/file"
    done
  '';
```

that should be equivalent but shorter and sleaker.
