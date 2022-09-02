From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add emulatorAvailable
Date: Fri, 02 Sep 2022 07:36:05 +0000
Message-ID: <189314.rc961376540@nixpkgs.nixlore.dev>
In-Reply-To: <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
References: <189314@nixpkgs.nixlore.dev> <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189314#discussion_r961376540
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -189,6 +189,9 @@ rec {
>          then "${pkgs.mmixware}/bin/mmix"
>          else throw "Don't know how to run ${final.config} executables.";
>  
> +        emulatorAvailable = pkgs:

I'd rather replace the `throw` with `null` – that will also fail any string interpolation (which is required for emulator always anyways).

`tryEval` is arguably a bit of a code smell and it will also not always work, e.g. often `targetPackages` will be basically empty which we also can't catch (but could in the emulator function).
