From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 03 Apr 2021 11:55:11 +0000
Message-ID: <113940.rc606655823@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc604104724@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc604104724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r606655823
X-GitHub-Login: attila-lendvai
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

@SuperSandro2000 i considered turning on audit logging by default, and installing a config for it, but the size of the log file is not trivial, so i changed my mind. instead of deleting what i had, i just commented it out.

do you prefer such things deleted instead?
