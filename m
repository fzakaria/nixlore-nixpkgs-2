From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Fri, 04 Jun 2021 21:39:55 +0000
Message-ID: <125600.c855014330@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855014330
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example usage of the option for customizing the image.

```nix
{ pkgs, ... }:
{
  virtualisation.anbox = {
    enable = true;
    image = pkgs.anbox-postmarketos-image;

    # https://gitlab.com/postmarketOS/pmaports/-/blob/bf6ad7a78c5506eb5ad9089e87f9c1cf7e8cd1f8/main/anbox-image/APKBUILD#L39-63
    imageModifications =
      let
        fdroid_apk = pkgs.fetchurl {
          url = "https://f-droid.org/repo/org.fdroid.fdroid_1013000.apk";
          sha256 = "1n5zcxsfn42b3i067pnkjy3xf5ljs0fj9h01v69xfincr84mlh0y";
        };
        fdroidpriv_apk = pkgs.fetchurl {
          url = "https://f-droid.org/repo/org.fdroid.fdroid.privileged_2120.apk";
          sha256 = "1axa72vfd8qq2dyk7d171vpwb6rf5ps59zrchhhgqmrqmpv88gww";
        };
      in
    ''
      (PS4=" $ "; set -x

        echo "Disabling su"
        rm -v system/xbin/su

        echo "Installing FDroid"
        mkdir system/app/FDroid
        mkdir system/priv-app/FDroid

        cp "${fdroid_apk}"     system/app/FDroid/${fdroid_apk.name}
        cp "${fdroidpriv_apk}" system/priv-app/FDroid/${fdroidpriv_apk.name}

        chmod 0644 system/app/FDroid/*
        chmod 0644 system/priv-app/FDroid/*
      )
    '';
  };
}
```

Customised this way, the end-user does not need to install F-Droid themselves, and F-Droid does not require additional fiddling around to install apps.

I personally do not think such things belong in Nixpkgs... Mainly because this uses some pre-built APKs...

Maybe we could provide a common way to pre-install any APK? Though I see that as a future improvement. The basic foundations exists to give the end-users the ability to do what they want.
