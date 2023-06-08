From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Thu, 08 Jun 2023 20:51:26 +0000
Message-ID: <225877.rc1223537051@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1223537051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -122,7 +146,7 @@ Keep an old app running and swap the ports when the new one is booted.
>          script = ''
>            set -xe
>            mkdir -p ${incoming}
> -          { tail -F ${cfg.keterRoot}/log/keter/current.log -n 0 & ${cfg.keterPackage}/bin/keter ${globalKeterConfigFile}; }
> +          ${cfg.package}/bin/keter ${globalKeterConfigFile};

We could use lib.getExe here
