From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Tue, 30 May 2023 19:35:33 +0000
Message-ID: <234811.rc1210739989@nixpkgs.nixlore.dev>
In-Reply-To: <234811.patch.0d556baa1b71@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev> <234811.patch.0d556baa1b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#discussion_r1210739989
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -61,8 +61,17 @@ in
> [...]
> +        attachment-cache-dir = mkDefault "/var/lib/ntfy-sh/attachments";
> +        cache-file = mkDefault "/var/lib/ntfy-sh/cache-file.db";
>        };
>  
> +      systemd.tmpfiles.rules = [
> +        "f ${cfg.settings.auth-file} 0600 ${user} ${group} - -"
> +        "d ${cfg.settings.attachment-cache-dir} 0700 ${user} ${group} - -"
> +        "f ${cfg.settings.cache-file} 0600 ${user} ${group} - -"

```suggestion
        "f ${cfg.settings.auth-file} 0600 ${cfg.user} ${cfg.group} - -"
        "d ${cfg.settings.attachment-cache-dir} 0700 ${cfg.user} ${cfg.group} - -"
        "f ${cfg.settings.cache-file} 0600 ${cfg.user} ${cfg.group} - -"
```
