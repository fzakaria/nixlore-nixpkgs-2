From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Wed, 05 Jul 2023 00:23:40 +0000
Message-ID: <239052.rc1252424761@nixpkgs.nixlore.dev>
In-Reply-To: <239052.rc1249581469@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.rc1249581469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1252424761
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, libsForQt5
> +, pynitrokey
> +, pythonOlder
> +, pyudev
> +}:
> +
> +let
> +  pyqt5-stubs = callPackage ./pyqt5-stubs.nix { };

As discussed following your hint in https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1192837426 this would lead to collisions because it requires a different pyqt5 (with many optional features enabled) and would collide with the "normal" pyqt5 in pythonPackages.
