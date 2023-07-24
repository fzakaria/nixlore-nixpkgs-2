From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 15:46:56 +0000
Message-ID: <231951.rc1272447180@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1272447180
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/stub.nix b/pkgs/tools/system/lanzaboote/stub.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-uj7+X0mQxKfbLcSbg4SfHFyp2SHIymwBDzDFvJdcGD8=";
> +
> +  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
> +  # RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}lld-link";
> +  RUSTFLAGS = if uefiLinker != null then "-Clinker=${uefiLinker}/bin/lld-link" else "";
> +  # Necessary because otherwise we will get (useless) hardening options in front of
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  hardeningDisable = [ "all" ];

This should be disabled in the UEFI stdenv too.
