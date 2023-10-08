From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 16:57:40 +0000
Message-ID: <259629.rc1349746431@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349746431
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,45 +1,38 @@
> [...]
> -      url = "https://github.com/sigrokproject/pulseview/commit/ae726b70a7ada9a4be5808e00f0c951318479684.patch";
> -      hash = "sha256-6bFXFAnTO+MBUmslw55gWWSCCPwnejqKGpHeJOoH0e8=";
> -    })
> +  ] ++ lib.optionals stdenv.isLinux [
> +    bluez
> +    util-linux
> +    libselinux
> +    libsepol

While these remove the warning from the gio pkg-config file, I'm not really convinced that they are necessary. Everything builds fine without them. It would be interesting to understand if their presence/absence makes any functional difference in pulseview.

If I manually query the flags, no error for mount.pc et al is raised.

```console
$ nix develop -f . pulseview
$ pkg-config --print-requires gio-2.0
glib-2.0
gobject-2.0
```
