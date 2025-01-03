From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 09:44:53 +0000
Message-ID: <242084.rc1901618513@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901618513
X-GitHub-Login: erikarvstedt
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

To allow users to override exporter options, set the options value in `config` so that they get the standard priority instead of the `OptionDefault` priority.
