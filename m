From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 17 May 2021 04:31:48 +0000
Message-ID: <107938.rc633214965@nixpkgs.nixlore.dev>
In-Reply-To: <107938.rc632662014@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.rc632662014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r633214965
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -112,7 +116,7 @@ let
>    mkBorgWrapper = name: cfg: mkWrapperDrv {
>      original = "${pkgs.borgbackup}/bin/borg";
>      name = "borg-job-${name}";
> -    set = { BORG_REPO = cfg.repo; } // (mkPassEnv cfg) // cfg.environment;
> +    set = mkBorgEnvironment cfg;

Same question applies to `BORG_REPO`/`BORG_RSH` - what if the user that runs the wrapper can't access the ssh key?
The wrapper script isn't meant to work when run by any user - that's not its purpose.
Users would have to run it as `config.services.borgbackup.jobs.<name>.user`, which is fine.
