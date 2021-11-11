From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Thu, 11 Nov 2021 20:41:25 +0000
Message-ID: <99196.rc747804044@nixpkgs.nixlore.dev>
In-Reply-To: <99196.patch.fd9d18520621@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev> <99196.patch.fd9d18520621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#discussion_r747804044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -279,6 +291,46 @@ in {
> [...]
> +              (in seconds) or a time span value, e.g.,
> +              <literal>"5min 20s"</literal>.
> +            '';
> +            example = "5 min";
> +          };
> +
> +          restartSec = mkOption {
> +            type = with types; nullOr (either str (listOf str));

What would a list of strings mean?
