From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/solanum: implement reload and allow config changes
Date: Mon, 31 May 2021 03:02:31 +0000
Message-ID: <125019.rc642182568@nixpkgs.nixlore.dev>
In-Reply-To: <125019.patch.60c62214f5a3@nixpkgs.nixlore.dev>
References: <125019@nixpkgs.nixlore.dev> <125019.patch.60c62214f5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125019#discussion_r642182568
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -78,12 +78,20 @@ in
> [...]
>          wantedBy = [ "multi-user.target" ];
> +        reloadIfChanged = true;
> +        restartTriggers = [
> +          configFile
> +        ];
>          serviceConfig = {
> -          ExecStart   = "${solanum}/bin/solanum -foreground -logfile /dev/stdout -configfile ${configFile} -pidfile /run/solanum/ircd.pid";
> +          ExecStart = "${solanum}/bin/solanum -foreground -logfile /dev/stdout -configfile /etc/solanum/ircd.conf -pidfile /run/solanum/ircd.pid";

With #125011 I think you can omit this option, however the config loading code is so ancient that it may be better to be explicit here.
