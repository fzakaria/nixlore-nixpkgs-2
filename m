From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 09 Jul 2023 15:37:41 +0000
Message-ID: <242084.rc1257503046@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1257503046
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,9 +207,41 @@ in
> [...]
> +        description = lib.mdDoc ''
> +          Configured when to run the backup service systemd unit (DayOfWeek Year-Month-Day Hour:Minute:Second).
> +        '';
> +      };
> +
> +      options = mkOption {
> +         type = types.str;
> +         default = "-c -d";

Please use long options by default as they explain themselves better.

I'd also prefer this to be a more abstract type. A listOf string or perhabs even an attrset via `lib.cli.toGNUCommandLineShell`.
