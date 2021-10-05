From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Tue, 05 Oct 2021 14:45:45 +0000
Message-ID: <136039.rc722317458@nixpkgs.nixlore.dev>
In-Reply-To: <136039.patch.3d79c9250aad@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.patch.3d79c9250aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = "Prowlarr";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;

Can we remove `dataDir`, `user` and `group` in favor of `DynamicUser`? We probably don't need a static uid/gid setup and `StateDirectory` takes care of permissions, so you could remove the tmpfiles rule as well.

```
DynamicUser = true;
User = "prowlarr";
StateDirectory = "prowlarr";
```
