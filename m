From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 21:12:49 +0000
Message-ID: <124261.rc638273741@nixpkgs.nixlore.dev>
In-Reply-To: <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev> <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#discussion_r638273741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -129,6 +129,9 @@ with import ../../lib/qemu-flags.nix { inherit pkgs; };
>      # Make sure we use the Guest Agent from the QEMU package for testing
>      # to reduce the closure size required for the tests.
>      services.qemuGuest.package = pkgs.qemu_test.ga;
> +
> +    # Squelch warning about unset system.stateVersion
> +    system.stateVersion = lib.trivial.release;

This breaks tests that set `system.stateVersion`.
```suggestion
    system.stateVersion = lib.mkDefault lib.trivial.release;
```
Btw, there's a `with lib` further up the file.
