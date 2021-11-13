From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Sat, 13 Nov 2021 14:31:34 +0000
Message-ID: <99196.rc748729227@nixpkgs.nixlore.dev>
In-Reply-To: <99196.rc747804044@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev> <99196.rc747804044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#discussion_r748729227
X-GitHub-Login: toonn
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

I think I may have copied it blindly from `startAt`? Not sure, reading the systemd documentation it doesn't look like it would make sense. Good catch!
