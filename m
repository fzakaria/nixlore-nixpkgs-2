From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Tue, 29 Nov 2022 17:37:04 +0000
Message-ID: <202754.rc1035063048@nixpkgs.nixlore.dev>
In-Reply-To: <202754.patch.13f8179eb30f@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev> <202754.patch.13f8179eb30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#discussion_r1035063048
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -1,7 +1,41 @@
> [...]
> +  # unstable.host-config and unstable.target-applies-to-host which seems to
> +  # result in the link arguments above being ignored and thus link failures.
> +  # All it is there to do anyway is just to do stuff with musl and cross
> +  # compilation, which doesn't work on macOS anyway so we can just stub it
> +  # on macOS.
> +  #
> +  # See https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1326894295
> +  myCargoSetupHook = rustPlatform.cargoSetupHook.overrideAttrs (old: {

Nit: a prefix like `sapling` or `override` sounds a bit cleaner than `my`
