From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: set after to requires, type to oneshot and remove wantedBy
Date: Mon, 22 May 2023 15:46:18 +0000
Message-ID: <233423.rc1200698533@nixpkgs.nixlore.dev>
In-Reply-To: <233423.patch.37c95bc86883@nixpkgs.nixlore.dev>
References: <233423@nixpkgs.nixlore.dev> <233423.patch.37c95bc86883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233423#discussion_r1200698533
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -125,13 +125,15 @@ in
> [...]
>        inherit (cfg) startAt;
>  
>        wantedBy = [ "multi-user.target" ];
>  
>        requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
>  
> +      after = requires;
> +

I believe the right thing to do here is to remove the dependencies and instead specify `serviceConfig.Type = "oneshot"`.  This should disable the service until the timer fires.

```suggestion
    systemd.services.self-deploy = {
      inherit (cfg) startAt;

      serviceConfig.Type = "oneshot";

```
