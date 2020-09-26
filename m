From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Sat, 26 Sep 2020 20:24:33 +0000
Message-ID: <98869.rc495492213@nixpkgs.nixlore.dev>
In-Reply-To: <98869.rc495470818@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.rc495470818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r495492213
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -30,13 +30,17 @@
> [...]
>    featureDependencies = {
>      # Storage plugins
>      udisks        = [ dbus ];
>      webdav        = [ curl expat ];
>      # Input plugins
>      curl          = [ curl ];
> +    # Disabled because the mpd binary has the wrong output of liburing in its
> +    # RUNPATH

If `io_uring` is enabled, the build itself succeeds, but the tests fail because the binary isn't built correctly. `liburing.so` isn't found because the wrong output of `liburing` is inserted into the `RUNPATH` of the `mpd` binary. The meson wrapper of `pkg-config` seems to be unable to deal with the way `liburing` is installed in nixpkgs. If I remove the `lib` output of `liburing`, then everything builds, but I don't want to do that in this PR because it would trigger a much larger rebuild.
