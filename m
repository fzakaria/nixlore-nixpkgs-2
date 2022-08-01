From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 21:00:15 +0000
Message-ID: <184586.rc934916111@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934916111
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "sftpgo";
> +        ReadWritePaths = cfg.dataDir;
> +        LimitNOFILE = 8192; # taken from upstream
> +        KillMode = "mixed";
> +        ExecStart = "${cfg.package}/bin/sftpgo serve ${escapeShellArgs cfg.extraArgs}";

`Exec*` aren't actually shell, `utils.escapeSystemdExecArgs` is better suited
