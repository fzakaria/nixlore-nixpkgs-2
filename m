From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullmailer: Always adjust ownership of spool directories
Date: Sun, 04 Sep 2022 16:49:02 +0000
Message-ID: <189275.rc962341834@nixpkgs.nixlore.dev>
In-Reply-To: <189275.rc962331144@nixpkgs.nixlore.dev>
References: <189275@nixpkgs.nixlore.dev> <189275.rc962331144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189275#discussion_r962341834
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
> @@ -212,6 +212,9 @@ with lib;
>  
>      systemd.tmpfiles.rules = [
>        "d /var/spool/nullmailer - ${cfg.user} - - -"

I think it could, but it's not necessary. Even if the permission is the default 755, it doesn't give access to anything sensitive. Besides the subdirectories, there is only `/var/spool/nullmailer/trigger`, with permission 660. I didn't want to change the permissions here, because somebody may depend on it somehow.
