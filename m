From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add emulatorAvailable
Date: Sun, 11 Sep 2022 10:50:49 +0000
Message-ID: <189314.rc967804582@nixpkgs.nixlore.dev>
In-Reply-To: <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
References: <189314@nixpkgs.nixlore.dev> <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189314#discussion_r967804582
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -158,38 +158,47 @@ rec {
>          if final.isMacOS then "MACOSX_DEPLOYMENT_TARGET"
>          else if final.isiOS then "IPHONEOS_DEPLOYMENT_TARGET"
>          else null;
> +    } // (
> +      let
> +        emulators = pkgs:

Perhaps call this `selectEmulator` or something. `emulator` and `emulators` is a bit confusing.
