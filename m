From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: enable darwin build
Date: Sun, 18 Oct 2020 18:47:24 +0000
Message-ID: <100750.rc507198390@nixpkgs.nixlore.dev>
In-Reply-To: <100750.patch.da3c0ca0ddc4@nixpkgs.nixlore.dev>
References: <100750@nixpkgs.nixlore.dev> <100750.patch.da3c0ca0ddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100750#discussion_r507198390
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/boolector/default.nix b/pkgs/applications/science/logic/boolector/default.nix
> @@ -40,22 +38,61 @@ stdenv.mkDerivation rec {
>      cd ../src
>      find . -iname '*.h' -exec cp --parents '{}' $dev/include \;
>      rm -rf $dev/include/tests
> -  '';
> +  '' + (
> +    if stdenv.isDarwin then ''
> +      install_name_tool -change libboolector.dylib $lib/lib/libboolector.dylib $out/bin/boolector
> +      install_name_tool -change libbtor2parser.dylib ${btor2tools.lib}/lib/libbtor2parser.dylib $out/bin/boolector

This indicates that the install_name of btor2tools isn't set correctly, fixing the build there will elevate this problem for all projects that depend on it.
