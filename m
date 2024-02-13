From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Tue, 13 Feb 2024 10:07:35 +0000
Message-ID: <248287.rc1487534889@nixpkgs.nixlore.dev>
In-Reply-To: <248287.patch.0fd20fff86bf@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev> <248287.patch.0fd20fff86bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#discussion_r1487534889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
> @@ -85,6 +85,16 @@ in
>            Type = "forking";
>            ExecStart = "${package}/bin/vpnserver start";
>            ExecStop = "${package}/bin/vpnserver stop";
> +          KillMode = "process";

We should try to deduplicate those units a bit
