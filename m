From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 15:32:21 +0000
Message-ID: <242084.rc1903115380@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1903090225@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1903090225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903115380
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,60 @@ in
> [...]
> +      directory = lib.mkOption {
> +        type = lib.types.str;
> +        default = cfg.dataDir + "/exports";
> +        defaultText = "\${dataDir}/exports";
> +        description = "Directory to store exports.";
> +      };
> +
> +      onCalendar = lib.mkOption {

Yeah, there's arguments in all kinds of directions here and I agree that standardizing this should be separate. I'll keep it as is.
