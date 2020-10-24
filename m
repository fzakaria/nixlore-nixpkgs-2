From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use official build settings
Date: Sat, 24 Oct 2020 10:01:44 +0000
Message-ID: <101467.rc511374161@nixpkgs.nixlore.dev>
In-Reply-To: <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
References: <101467@nixpkgs.nixlore.dev> <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101467#discussion_r511374161
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -163,11 +158,24 @@ let
> [...]
> +
>        # Required for patchShebangs (unsupported interpreter directive, basename: invalid option -- '*', etc.):
> -      substituteInPlace native_client/SConstruct \
> -        --replace "#! -*- python -*-" ""
> -      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
> -        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f"
> +      substituteInPlace native_client/SConstruct --replace "#! -*- python -*-" ""
> +      if [ -e third_party/harfbuzz-ng/src/src/update-unicode-tables.make ]; then

Guess that's in preparation of a later PR that will remove the bundled `harfbuzz`.
