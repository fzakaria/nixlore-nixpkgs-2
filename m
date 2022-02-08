From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 08 Feb 2022 11:15:03 +0000
Message-ID: <158586.rc801520357@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r801520357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,396 @@
> [...]
> +      description = "Preperation tasks for snipe-it";
> +      before = [ "phpfpm-snipe-it.service" ];
> +      after = optional db.createLocally "mysql.service";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = user;
> +        WorkingDirectory = "${snipe-it}";

```suggestion
        WorkingDirectory = snipe-it;
```
