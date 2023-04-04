From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-neb: Replace PermissionsStartOnly with executable prefix
Date: Tue, 04 Apr 2023 05:15:31 +0000
Message-ID: <224549.rc1156735392@nixpkgs.nixlore.dev>
In-Reply-To: <224549.rc1156638515@nixpkgs.nixlore.dev>
References: <224549@nixpkgs.nixlore.dev> <224549.rc1156638515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224549#discussion_r1156735392
X-GitHub-Login: Mic92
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

My intention was to treat the secret file as the dotenv format. I just learned that one can also do: `set -o allexport; source .env; set +o allexport`
However there is one difference as i.e. if you have `FOO=$(hostname)` in your file it's interpreted as shell when using source whereas using export will preserve the actual content. I think I prefer using export for this reason.
