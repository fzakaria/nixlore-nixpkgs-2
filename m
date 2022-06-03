From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/asf: add ipcPasswordFile option, only delete bot configs when managed by nixos, make preStart clearer
Date: Fri, 03 Jun 2022 01:59:58 +0000
Message-ID: <176030.rc888552147@nixpkgs.nixlore.dev>
In-Reply-To: <176030.patch.e438fad5e900@nixpkgs.nixlore.dev>
References: <176030@nixpkgs.nixlore.dev> <176030.patch.e438fad5e900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176030#discussion_r888552147
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -156,6 +160,7 @@ respectively `0` because NixOS takes care of updating everything.
>      users = {
>        users.asf = {
>          home = cfg.dataDir;
> +        homeMode = "700";

Does this also make the config.ASF.json (which is created by us) read only for the asf user? Currently it's readable by anyone (not a great idea because of the IPC password, even with this change)

We could always use chmod in the end if not
