From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Fri, 13 Aug 2021 22:21:23 +0000
Message-ID: <133716.rc688808405@nixpkgs.nixlore.dev>
In-Reply-To: <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r688808405
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -267,14 +267,14 @@ in
>              # syncoid may need zpool to get feature@extensible_dataset
>              path = [ "/run/booted-system/sw/bin/" ];
>              serviceConfig = {
> -              ExecStartPre =
> +              ExecStartPre = mkIf (cfg.user != "root") (

**This comment is outside the scope of this PR. I may make another PR for that later**
I think we should drop `cfg.user`, change `commands` to `listOf` instead of `attrsOf` and switch to `DynamicUser=` (which provides a temporary `$USER`), this would enable to send the same dataset to multiple targets and still use `zfs unallow` without a race-condition.
