From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Fri, 14 May 2021 16:47:48 +0000
Message-ID: <107938.rc632662014@nixpkgs.nixlore.dev>
In-Reply-To: <107938.patch.f2d7a78c2b21@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.patch.f2d7a78c2b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r632662014
X-GitHub-Login: dotlambda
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

This doesn't always make sense: What if the user that runs the wrapper doesn't have permission to execute `passCommand`?
