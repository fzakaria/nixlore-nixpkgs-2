From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: include GStreamer in closure
Date: Sat, 11 Mar 2023 15:40:44 +0000
Message-ID: <214031.rc1133110928@nixpkgs.nixlore.dev>
In-Reply-To: <214031.rc1133083517@nixpkgs.nixlore.dev>
References: <214031@nixpkgs.nixlore.dev> <214031.rc1133083517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214031#discussion_r1133110928
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -40,6 +42,7 @@ in
>      postFixup = lib.optionalString useSteamRun ''
>        substituteInPlace $out/bin/XIVLauncher.Core \
>          --replace 'exec' 'exec ${steam-run}/bin/steam-run'
> +      wrapProgram $out/bin/XIVLauncher.Core --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"

ugh, good point – it should probably be unconditional, I'll fix that.
