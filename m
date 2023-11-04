From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sat, 04 Nov 2023 02:00:09 +0000
Message-ID: <238331.rc1382315398@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1381403634@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1381403634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382315398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,59 @@
> [...]
> +  emulator = platform: pkgs:
> +    if (emulatorAvailable platform pkgs)
> +    then selectEmulator platform pkgs
> +    else throw "Don't know how to run ${platform.config} executables.";
> +
> + canExecutePlaceholder        = self: plat: canExecute self plat;
> + emulatorAvailablePlaceholder = self: pkgs: emulatorAvailable self pkgs;
> + emulatorPlaceholder          = self: pkgs: emulator self pkgs;

See https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382315387
