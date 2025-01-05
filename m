From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 05 Jan 2025 06:30:19 +0000
Message-ID: <242084.rc1903205526@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1903157217@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1903157217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903205526
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,60 @@ in
> [...]
> +          format.
> +
> +          `null` disables the timer; allowing you to trigger the
> +          `paperless-exporter` service through other means.
> +        '';
> +      };
> +
> +      options = lib.mkOption {

Yeah, I've been pondering that already but was divided whether `settings` is right for command line arguments... ;)

I'll go with `settings` as the RFC is referring to CLI arguments, too.
