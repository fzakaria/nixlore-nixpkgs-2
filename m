From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add emulatorAvailable
Date: Sun, 11 Sep 2022 10:50:02 +0000
Message-ID: <189314.rc967804454@nixpkgs.nixlore.dev>
In-Reply-To: <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
References: <189314@nixpkgs.nixlore.dev> <189314.patch.20f90d392141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189314#discussion_r967804454
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -158,38 +158,47 @@ rec {
> [...]
> +          else if final.isMmix
> +          then "${pkgs.mmixware}/bin/mmix"
> +          else null;
> +      in {
> +        emulator = pkgs:
> +          if (final.emulatorAvailable pkgs)
> +          then emulators pkgs
> +          else throw "Don't know how to run ${final.config} executables.";

```suggestion
        emulatorAvailable = pkgs: !lib.isNull (emulators pkgs);

        emulator = pkgs:
          if (final.emulatorAvailable pkgs)
          then emulators pkgs
          else throw "Don't know how to run ${final.config} executables.";
```

(and delete line below, GH won't let me do that in a review suggestion.)
