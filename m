From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower, power-profiles-daemon: Fix GI_TYPELIB_PATH for tests
Date: Sun, 24 Jul 2022 17:06:20 +0000
Message-ID: <182687.rc928286703@nixpkgs.nixlore.dev>
In-Reply-To: <182687.patch.ae5ee4259707@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev> <182687.patch.ae5ee4259707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687#discussion_r928286703
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -67,6 +67,9 @@ stdenv.mkDerivation rec {
>      glib
>      polkit
>      python3 # for cli tool
> +    # Used only for check, but gobject-introspection doesn't populate
> +    # GI_TYPELIB_PATH with checkInputs since https://github.com/NixOS/nixpkgs/pull/177538

this is actually a manifestation of https://github.com/NixOS/nixpkgs/issues/161570 (checkInputs adds to nativeBuildInputs)
gobject-introspection actually does the right thing now so this issue was exposed
