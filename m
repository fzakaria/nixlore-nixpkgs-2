From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: set after to requires, type to oneshot and remove wantedBy
Date: Wed, 24 May 2023 14:22:06 +0000
Message-ID: <233423.rc1204246887@nixpkgs.nixlore.dev>
In-Reply-To: <233423.patch.37c95bc86883@nixpkgs.nixlore.dev>
References: <233423@nixpkgs.nixlore.dev> <233423.patch.37c95bc86883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233423#discussion_r1204246887
X-GitHub-Login: jsoo1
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

```suggestion
    systemd.services.self-deploy = {
```
