From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: add automaticRestart option
Date: Tue, 06 Jun 2023 15:39:20 +0000
Message-ID: <236025.rc1219881971@nixpkgs.nixlore.dev>
In-Reply-To: <236025.patch.2e582d4edc75@nixpkgs.nixlore.dev>
References: <236025@nixpkgs.nixlore.dev> <236025.patch.2e582d4edc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236025#discussion_r1219881971
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -155,6 +159,27 @@ in
> [...]
> +          Because of various issues Invidious must be restarted often, at least once a day, ideally every hour.
> +          This option enables the automatic restarting of the Invidious instance.
> +        '';
> +      };
> +
> +      delay = lib.mkOption {
> +        type = types.str;
> +        default = "1d";

We talked over Matrix, where you showed that people recommend 1 hour as the default, so I think we should set that here
