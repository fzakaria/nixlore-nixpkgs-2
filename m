From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 375 -> 377
Date: Thu, 01 Dec 2022 08:42:57 +0000
Message-ID: <203203.rc1036831711@nixpkgs.nixlore.dev>
In-Reply-To: <203203.patch.48e8a5c7fcd1@nixpkgs.nixlore.dev>
References: <203203@nixpkgs.nixlore.dev> <203203.patch.48e8a5c7fcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203203#discussion_r1036831711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
> @@ -81,37 +81,13 @@ stdenv.mkDerivation rec {
> [...]
> -        echo "${pname} is already up-to-date"
> -      fi
> -    '';
> +    updateScript = gitUpdater {
> +      # No nicer place to find latest release.
> +      url = "https://github.com/ThomasDickey/xterm-snapshots.git";
> +      rev-prefix = "xterm-";
> +      # # Tags that end in letters are unstable

Double comment char but thanks for simplifying this overly complicated updater
