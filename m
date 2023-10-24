From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 09:34:39 +0000
Message-ID: <231951.rc1369881565@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369881565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/uefi/lanzaboote/default.nix b/pkgs/os-specific/uefi/lanzaboote/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}lld-link -Clinker-flavor=lld-link";
> +  # Does not support MSVC style options yet (?).
> +  auditable = false;
> +  hardeningDisable = [ "relro" "bindnow" ];
> +
> +  meta.platforms = lib.filter (x: x.isEfi) lib.platforms.all;

that meta is not that complete
