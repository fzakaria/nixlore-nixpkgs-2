From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 22 Oct 2023 07:53:45 +0000
Message-ID: <238331.rc1367856764@nixpkgs.nixlore.dev>
In-Reply-To: <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1367856764
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,60 @@
> [...]
> +  emulatorAvailable = platform: pkgs: (selectEmulator platform pkgs) != null;
> +
> +  emulator = platform: pkgs:
> +    if (emulatorAvailable platform pkgs)
> +    then selectEmulator platform pkgs
> +    else throw "Don't know how to run ${platform.config} executables.";
> +
> + isCompatiblePlaceholder      = _: throw    "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";

If this has been deprecated for over a year, maybe we can just remove it now?
