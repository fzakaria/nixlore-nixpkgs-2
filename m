From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix pam_tty_audit config
Date: Sat, 04 Jun 2022 16:13:52 +0000
Message-ID: <174951.rc889584700@nixpkgs.nixlore.dev>
In-Reply-To: <174951.patch.8111e4f113b4@nixpkgs.nixlore.dev>
References: <174951@nixpkgs.nixlore.dev> <174951.patch.8111e4f113b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174951#discussion_r889584700
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -594,12 +594,13 @@ let
> [...]
>            '' +
> -          optionalString cfg.ttyAudit.enable ''
> -            session required ${pkgs.pam}/lib/security/pam_tty_audit.so
> -                open_only=${toString cfg.ttyAudit.openOnly}
> -                ${optionalString (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"}
> -                ${optionalString (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"}
> -          '' +
> +          optionalString cfg.ttyAudit.enable (concatStringsSep " \\\n  " ([

I'm not even so sure this needs line endings in the first place. It just needs spaces afaik. I messed up the previous thing.
