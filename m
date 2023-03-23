From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: disable updater by default
Date: Thu, 23 Mar 2023 13:17:17 +0000
Message-ID: <222269.rc1146184402@nixpkgs.nixlore.dev>
In-Reply-To: <222269.rc1142873622@nixpkgs.nixlore.dev>
References: <222269@nixpkgs.nixlore.dev> <222269.rc1142873622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222269#discussion_r1146184402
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
> +

> 1. Depending on how they are implemented, they might allow software maintainers to get a rough idea how many use their software.

We often disable such data collections in nixpkgs, too as they are more often than not missing the appropriate privacy policies, similar to DFSG from Debian.

Also the notification is for most people none actionable.



> I agree with your reasoning, hence, I am in favor of mkDefault.

I don't really care but if it makes you happy I add that.
