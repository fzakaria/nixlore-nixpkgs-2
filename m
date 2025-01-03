From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 07:51:16 +0000
Message-ID: <242084.rc1901540857@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901540857
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +      options = lib.mkOption {
> +         type = lib.types.attrs;
> +         default = {
> +          "no-progress-bar" = true;
> +          "--no-color" = true;
> +          "--compare-checksums" = true;
> +          "--delete" = true;

Yeah, the dashes were a mistake. For some reason I couldn't run the tests yesterday, but they work now. I think was invoking the tests incorrectly and ended up with a wrong package in my environment... 

I was expecting the override to be tricky here, too. I'd be happy to switch to a list ... however, the override question still stands. We could split the defaults and keep `--no-color` and `--no-progress-bar` statically and only put `--compare-checksums` and `--delete-checksums` in the configurable settings. =

What do you think?
