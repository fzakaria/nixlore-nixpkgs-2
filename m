From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Mon, 08 Nov 2021 11:52:10 +0000
Message-ID: <144267.rc744651748@nixpkgs.nixlore.dev>
In-Reply-To: <144267.rc743238785@nixpkgs.nixlore.dev>
References: <144267@nixpkgs.nixlore.dev> <144267.rc743238785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144267#discussion_r744651748
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optional withGUI wrapQtAppsHook;
> +  nativeBuildInputs = [ cmake pkg-config ] ++ lib.optional withGUI wrapQtAppsHook;

No, that's not what's breaking it. Upstream changes made Qt a required dependency whether the GUI is built or not, so the solution is to always add `wrapQtAppsHook` to the list.
