From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 11:51:06 +0000
Message-ID: <153426.rc778023023@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778023023
X-GitHub-Login: jtojnar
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

Should be fixed by https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/5054b48c9de655b4b48f7c801cb305d9eb122520
