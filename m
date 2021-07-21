From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Wed, 21 Jul 2021 22:46:21 +0000
Message-ID: <130827.rc674393744@nixpkgs.nixlore.dev>
In-Reply-To: <130827.patch.27585b98971f@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.patch.27585b98971f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r674393744
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -70,7 +74,6 @@ in mkDerivation rec {
>      # We're allowed to used the API ID of the Snap package:
>      "-DTDESKTOP_API_ID=611335"
>      "-DTDESKTOP_API_HASH=d524b414d21f4d37f08684c1df41ac9c"
> -    #"-DDESKTOP_APP_SPECIAL_TARGET=\"\"" # TODO: Error when set to "": Bad special target '""'
>      "-DTDESKTOP_LAUNCHER_BASENAME=telegramdesktop" # Note: This is the default

Maybe drop that line as well? It's up to upstream how to name the desktop file, isn't it? I think the main reason this option exist are flatpak and snap packages.
