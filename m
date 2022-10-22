From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix pam_tty_audit config
Date: Sat, 22 Oct 2022 21:39:29 +0000
Message-ID: <174951.rc1002586620@nixpkgs.nixlore.dev>
In-Reply-To: <174951.rc889584700@nixpkgs.nixlore.dev>
References: <174951@nixpkgs.nixlore.dev> <174951.rc889584700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174951#discussion_r1002586620
X-GitHub-Login: dpausp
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

We can either put everything on one line with spaces or multiple lines with escaped line breaks. I like the line breaks and we should get this in to fix it :)
