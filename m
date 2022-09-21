From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Wed, 21 Sep 2022 19:06:28 +0000
Message-ID: <188949.rc976894521@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc975940465@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc975940465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r976894521
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,223 @@
> [...]
> +        Type = "exec";
> +        EnvironmentFile = mkIf (cfg.secretFile != null) [ cfg.secretFile ];
> +        ExecStartPre = [
> +          # StateDirectory cannot be used when DynamicUser = true is set this way.
> +          # Indeed, it will try to create all the folders and realize one of them already exist.
> +          # Therefore, we have to create it ourselves.
> +          # $STATE_DIRECTORY is not available at this step.
> +          ''${pkgs.coreutils}/bin/mkdir -p "''${STATE_DIRECTORY}/listmonk/uploads"''

Very strange output. Definitely sounds like a bug in `systemd`! Please consider creating a minimal example and reporting upstream.

Thanks for the explanation!
