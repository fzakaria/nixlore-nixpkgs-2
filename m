From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: Add a default udhcpc dispatcher script
Date: Wed, 29 Jul 2020 00:08:42 +0000
Message-ID: <92581.rc461963222@nixpkgs.nixlore.dev>
In-Reply-To: <92581.patch.b657c899d6fd@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev> <92581.patch.b657c899d6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581#discussion_r461963222
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -31,6 +31,14 @@ let
>      CONFIG_FEATURE_UTMP n
>      CONFIG_FEATURE_WTMP n
>    '';
> +
> +  debianName = "busybox_1.30.1-5";
> +  debianTarball = fetchTarball {

you should use fetchzip instead of fetchTarball here. fetchTarball is a builtin, and I think has some different behavior on different Nix versions. That might be causing the CI error you're seeing.
