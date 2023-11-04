From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libbass: 2.4.15 -> 2.4.17
Date: Sat, 04 Nov 2023 12:15:07 +0000
Message-ID: <256414.rc1382381688@nixpkgs.nixlore.dev>
In-Reply-To: <256414.patch.737088460225@nixpkgs.nixlore.dev>
References: <256414@nixpkgs.nixlore.dev> <256414.patch.737088460225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256414#discussion_r1382381688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
> @@ -2,20 +2,22 @@
> [...]
> +        i686_linux = "libs/x86/libbass.so";
> +        x86_64-linux = "libs/x86_64/libbass.so";
> +        armv7l-linux = "libs/armhf/libbass.so";
> +        aarch64-linux = "libs/aarch64/libbass.so";
>        };
>        urlpath = "bass24-linux.zip";
> -      sha256 = "1lmysxfhy727zskavml3ibg5w876ir88923bm17c21s59w5lh7l8";
> +      hash = "sha256-bud59LhdqCHUpTg88+gmZZKiuhCP9Zl2dU/A+Ka05P0=";

You also need to update the hash below:
```
      hash = "sha256-1g7J1K9PG6B1CW0DDh4tEDrH1qewYUYgvWBpkScDL2U=";
    };

    bass_fx = {
      h = "C/bass_fx.h";
      version = "2.4.12.1";
      so = {
        i686_linux = "libs/x86/libbass_fx.so";
        x86_64-linux = "libs/x86_64/libbass_fx.so";
      };
      urlpath = "z/0/bass_fx24-linux.zip";
      hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
```
You can add yourself as a maintainer if you like.

By the way, your commits are not linked to your GH user. See [here](https://docs.github.com/en/pull-requests/committing-changes-to-your-project/troubleshooting-commits/why-are-my-commits-linked-to-the-wrong-user#commits-are-not-linked-to-any-user).
