From: "PeterZainzinger" <PeterZainzinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 13:52:47 +0000
Message-ID: <109477.rc563296089@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc563295707@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc563295707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563296089
X-GitHub-Login: PeterZainzinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -30,47 +30,44 @@
> [...]
>  , nss
>  , systemd
> +, callPackage
>  }:
>  let
> -  drvName = "flutter-${channel}-${version}";
> +  repository = callPackage ./repository.nix {
> +    inherit src pname version depsSha256;

I'm trying to use `dev` with your changes. This requires dart 2.12. So I do:

```nix
        version = "1.26.0-12.0.pre";
        channel = "dev";
        filename = "flutter_linux_${version}-${channel}.tar.xz";
        dartVersion = "2.12.0-133.7";
        dartVersionFull = "2.12.0-133.7.beta";
        mydart = pkgs.dart.override {
          version = dartVersion;
          sources = let
            base = "https://storage.googleapis.com/dart-archive/channels";
            x86_64 = "x64";
          in {
            "${dartVersion}-x86_64-linux" = builtins.fetchurl {
              url =
                "${base}/beta/release/${dartVersionFull}/sdk/dartsdk-linux-${x86_64}-release.zip";
              sha256 =
                "sha256:0lz4p1x99sj39cym702yd0sny5yqvik4hff4x3ji4sawzn8snzpy";
            };

          };
        };

        myflutter = pkgs.flutterPackages.mkFlutter rec {
          inherit version;
          dart = mydart;
          pname = "flutter";
          patches = [ ];
          src = builtins.fetchurl {
            url =
              "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
            sha256 =
              "sha256:02hldr1hs2h1hhqxh97dc2r2nrymsawrc5l8a78rnp7nfn3sjazs";
          };
          depsSha256 = "0d7vhk6axgqajy2d9ia9lc6awcnz6cc3n04r7hnh7bx4hb0jv0l1";

        };
```

But this fails because of the not passed overriden dart sdk
