From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: disable updater by default
Date: Thu, 23 Mar 2023 13:17:36 +0000
Message-ID: <222269.rc1146184852@nixpkgs.nixlore.dev>
In-Reply-To: <222269.patch.20842ac03956@nixpkgs.nixlore.dev>
References: <222269@nixpkgs.nixlore.dev> <222269.patch.20842ac03956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222269#discussion_r1146184852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -365,6 +365,8 @@ in
>      ];
>  
>      services.gitea.settings = {
> +      "cron.update_checker".ENABLED = false;

```suggestion
      "cron.update_checker".ENABLED = lib.mkDefault false;
```
