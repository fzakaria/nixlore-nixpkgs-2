From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nullmailer: Always adjust ownership of spool directories
Date: Thu, 13 Jul 2023 09:23:49 +0000
Message-ID: <189275.rc1262279722@nixpkgs.nixlore.dev>
In-Reply-To: <189275.rc962331144@nixpkgs.nixlore.dev>
References: <189275@nixpkgs.nixlore.dev> <189275.rc962331144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189275#discussion_r1262279722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
> @@ -212,6 +212,9 @@ with lib;
>  
>      systemd.tmpfiles.rules = [
>        "d /var/spool/nullmailer - ${cfg.user} - - -"

It turns out if we want to keep systemd hardening options and do not rely on setuid binaries, this needs to be widened to 770 and group nullmailer. Creating a PR for that later.
