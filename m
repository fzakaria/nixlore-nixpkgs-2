From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 25 Sep 2023 22:12:33 +0000
Message-ID: <247766.rc1336434854@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1336402049@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1336402049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1336434854
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -1,171 +1,121 @@
> [...]
> +    (lib.mesonEnable "xcb" xcbSupport)
> +  ] ++ (
> +    # The meson-cc-tests/ipc_rmid_deferred_release.c test program
> +    # won't do its job when cross compiling.
> +    let
> +      crossFile = writeText "cross-file.conf" ''
> +        [properties]
> +        ipc_rmid_deferred_release = 'false'

I made the same mistake — my Cairo PR also has the expected values for FreeBSD and NetBSD: https://github.com/NixOS/nixpkgs/pull/257301
