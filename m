From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 09 May 2022 12:33:05 +0000
Message-ID: <124261.rc867960544@nixpkgs.nixlore.dev>
In-Reply-To: <124261.patch.0329256fd82a@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev> <124261.patch.0329256fd82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#discussion_r867960544
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
> @@ -24,13 +24,15 @@ in lib.optionalAttrs stdenv.hostPlatform.isLinux (
>        system.nixos = dummyVersioning;
>        boot.loader.grub.enable = false;
>        fileSystems."/".device = "/dev/null";
> +      system.stateVersion = lib.trivial.release;

This one was redundant because of the default in `test-instrumentation.nix`. Removing in https://github.com/NixOS/nixpkgs/pull/171647.
