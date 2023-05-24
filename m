From: "tomaskala" <tomaskala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: set after to requires, type to oneshot and remove wantedBy
Date: Wed, 24 May 2023 14:41:03 +0000
Message-ID: <233423.rc1204288498@nixpkgs.nixlore.dev>
In-Reply-To: <233423.rc1204246887@nixpkgs.nixlore.dev>
References: <233423@nixpkgs.nixlore.dev> <233423.rc1204246887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233423#discussion_r1204288498
X-GitHub-Login: tomaskala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -125,13 +125,15 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    systemd.services.self-deploy = {
> +    systemd.services.self-deploy = rec {

We need the `rec` to set `after = requires`. Since we removed the `wantedBy` option, it shouldn't send the machine to a reboot loop.
