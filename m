From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr service: allow setting user and group
Date: Wed, 14 Jun 2023 12:00:29 +0000
Message-ID: <236428.rc1229490851@nixpkgs.nixlore.dev>
In-Reply-To: <236428.patch.2379a1113e9f@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev> <236428.patch.2379a1113e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428#discussion_r1229490851
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -27,13 +39,22 @@ in
>  
>        serviceConfig = {
>          Type = "simple";
> -        DynamicUser = true;
> +        User = cfg.user;
> +        Group = cfg.group;
>          StateDirectory = "prowlarr";
>          ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";

The dynamic user gets its state directory here. If it really needs a HOME directory, then that is just another environment variable.
