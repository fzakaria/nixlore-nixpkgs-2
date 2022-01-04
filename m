From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 13:15:24 +0000
Message-ID: <153426.rc778072420@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778023023@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778023023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778072420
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

I can confirm that the issue is fixed with the linked commit, so I'll remove this hunk.

The reason for having this substitution in the first place was because I was developing this PR against 21.11 where it is needed, and I haven't checked again for master.  So if we want to backport (and don't want to bump pipewire), then we can simplify this sed script by using `substituteInPlace --replace "'prefix'" "'rootprefix'"`.
