From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: Fix ExecStop
Date: Thu, 13 Aug 2020 23:03:53 +0000
Message-ID: <95374.rc470295506@nixpkgs.nixlore.dev>
In-Reply-To: <95374.patch.d0f5bee44248@nixpkgs.nixlore.dev>
References: <95374@nixpkgs.nixlore.dev> <95374.patch.d0f5bee44248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95374#discussion_r470295506
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -312,6 +312,7 @@ in {
>          serviceConfig = {
>            Type = "notify";
>            ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
> +          ExecStop = "${binaryNoDaemon} --kill";

are you using systemWide pulseaudio? Because that isn't the default in nixos and is greatly discouraged in use
(this is in the mkIf systemWide block)
