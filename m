From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Tue, 30 Mar 2021 13:38:35 +0000
Message-ID: <113940.rc604104724@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r604104724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
> @@ -0,0 +1,203 @@
> [...]
> +          NoNewPrivileges = true;
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStartPre = ''${cfg.package}/share/bee-clef/ensure-clef-account'';
> +          ExecStart = "${cfg.package}/share/bee-clef/bee-clef-service start";
> +          ExecStop ="${cfg.package}/share/bee-clef/bee-clef-service stop";
> +          Environment = [
> +            #''"AUDIT_LOG_FILE=${cfg.auditLogDir}/clef-audit-log${namePostfix}.log"''

Whats with this entry?
