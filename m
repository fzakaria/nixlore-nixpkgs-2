From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix pam_tty_audit config
Date: Sat, 04 Jun 2022 15:43:33 +0000
Message-ID: <174951.rc889576681@nixpkgs.nixlore.dev>
In-Reply-To: <174951.patch.8111e4f113b4@nixpkgs.nixlore.dev>
References: <174951@nixpkgs.nixlore.dev> <174951.patch.8111e4f113b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174951#discussion_r889576681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -594,12 +594,13 @@ let
> [...]
> -                ${optionalString (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"}
> -          '' +
> +          optionalString cfg.ttyAudit.enable (concatStringsSep " \\\n  " ([
> +            "session required ${pkgs.pam}/lib/security/pam_tty_audit.so"
> +          ] ++
> +            optional cfg.ttyAudit.openOnly "open_only" ++
> +            optional (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}" ++
> +            optional (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"

```suggestion
          ] ++ optional cfg.ttyAudit.openOnly "open_only"
          ++ optional (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"
          ++ optional (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"
```
I would normally write it like this but that much about formatting.

I can't really asses if the change is correct or we break more than we fix.
