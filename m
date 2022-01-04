From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:31:36 +0000
Message-ID: <153426.rc778125062@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778023023@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778023023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778125062
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -172,6 +173,11 @@ let
>        patchShebangs source/doc/input-filter.sh
>        patchShebangs source/doc/input-filter-h.sh
>        patchShebangs source/spa/tests/gen-cpp-test.py
> +
> +      # Don't try to put system service units into pkgs.systemd.
> +      sed -Ei "
> +        s@^(systemd_system_services_dir).*@\\1 = '$out/lib/systemd/system'@

Looks like this patch hasn't been released yet, so I'm gonna reference it in `patches`.
