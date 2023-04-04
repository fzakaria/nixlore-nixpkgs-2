From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-neb: Replace PermissionsStartOnly with executable prefix
Date: Tue, 04 Apr 2023 02:07:05 +0000
Message-ID: <224549.rc1156638783@nixpkgs.nixlore.dev>
In-Reply-To: <224549.rc1156638515@nixpkgs.nixlore.dev>
References: <224549@nixpkgs.nixlore.dev> <224549.rc1156638515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224549#discussion_r1156638783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -60,13 +60,12 @@ in {
> 
>        serviceConfig = {
>          ExecStartPre = lib.optional (cfg.secretFile != null)
> -          (pkgs.writeShellScript "pre-start" ''
> +          ("+" + pkgs.writeShellScript "pre-start" ''
>              umask 077
>              export $(xargs < ${cfg.secretFile})

No idea, ask @Mic92.
