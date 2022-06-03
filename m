From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/asf: add ipcPasswordFile option, only delete bot configs when managed by nixos, make preStart clearer
Date: Fri, 03 Jun 2022 09:34:01 +0000
Message-ID: <176030.rc888786649@nixpkgs.nixlore.dev>
In-Reply-To: <176030.rc888552147@nixpkgs.nixlore.dev>
References: <176030@nixpkgs.nixlore.dev> <176030.rc888552147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176030#discussion_r888786649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -156,6 +160,7 @@ respectively `0` because NixOS takes care of updating everything.
>      users = {
>        users.asf = {
>          home = cfg.dataDir;
> +        homeMode = "700";

That is created in the preStart section of the systemd unit? I think that is running as the asf user. I chmod the directory to 700 already and didn't find any regressions.
