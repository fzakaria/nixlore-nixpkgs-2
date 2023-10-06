From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: Add the possibility of using local storage instead of S3
Date: Fri, 06 Oct 2023 10:02:31 +0000
Message-ID: <259254.rc1348511500@nixpkgs.nixlore.dev>
In-Reply-To: <259254.patch.be68df309d58@nixpkgs.nixlore.dev>
References: <259254@nixpkgs.nixlore.dev> <259254.patch.be68df309d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259254#discussion_r1348511500
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -557,7 +563,10 @@ in
>      systemd.tmpfiles.rules = [
>        "f ${cfg.secretKeyFile} 0600 ${cfg.user} ${cfg.group} -"
>        "f ${cfg.utilsSecretFile} 0600 ${cfg.user} ${cfg.group} -"
> -      "f ${cfg.storage.secretKeyFile} 0600 ${cfg.user} ${cfg.group} -"
> +      (if (cfg.storage.storageType == "s3") then
> +        "f ${cfg.storage.secretKeyFile} 0600 ${cfg.user} ${cfg.group} -"
> +      else
> +        "d /var/lib/outline/data 0700 ${cfg.user} ${cfg.group} - -")

Let's make this directory configurable :)
