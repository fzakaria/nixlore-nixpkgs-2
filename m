From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Add support for `-display dbus` on Linux
Date: Thu, 10 Nov 2022 12:22:45 +0000
Message-ID: <196314.rc1019034125@nixpkgs.nixlore.dev>
In-Reply-To: <196314.rc996526377@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev> <196314.rc996526377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314#discussion_r1019034125
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -27,6 +27,7 @@
>  , tpmSupport ? true
>  , uringSupport ? stdenv.isLinux, liburing
>  , canokeySupport ? false, canokey-qemu
> +, dbusDisplaySupport ? stdenv.isLinux

As the maintainer of the package I'd really rather not see platform-specific functionality differences where they're not absolutely necessary.

If it absolutely must be disabled on Darwin, it should be `!stdenv.isDarwin` rather than `stdenv.isLinux`, because there's no reason to disable it for other platforms (e.g. BSD) just because it's broken on Darwin.  It should also have a comment explaining that it's not fundamentally broken on Darwin, just broken at present.
