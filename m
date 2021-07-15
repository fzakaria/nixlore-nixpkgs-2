From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 17:13:20 +0000
Message-ID: <130270.rc670661468@nixpkgs.nixlore.dev>
In-Reply-To: <130270.rc670658182@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.rc670658182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670661468
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -28,15 +28,19 @@
>  , nss
>  , pango
>  , systemd
> +, udev
>  , xdg-utils
> +, ver ? "8.1.1"
> +, hash ? "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy"
> +, channel ? "stable"

With `overwriteAttr`, I was having to override the version and src file, an I kept ending up with inconsistencies:

```
  _1password-gui = local._1password-gui.overrideAttrs {
    version = "8.1.2-10.BETA";
    hash = "0241kxvwyq2j273msqqcf45lc2d2r6njjng5aq554vxsfrw569b7";
    channel = "beta";
    src = pkgs.fetchurl {
      url = "https://downloads.1password.com/linux/tar/${channel}/x86_64/1password-${version}.x64.tar.gz";
      hash = "sha256:${hash}";
    };
  });
```

If I leave out `src` in my override, it doesn't get the replacement hash or version.
