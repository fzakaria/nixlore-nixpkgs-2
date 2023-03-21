From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: disable updater by default
Date: Tue, 21 Mar 2023 04:15:12 +0000
Message-ID: <222269.rc1142873622@nixpkgs.nixlore.dev>
In-Reply-To: <222269.patch.20842ac03956@nixpkgs.nixlore.dev>
References: <222269@nixpkgs.nixlore.dev> <222269.patch.20842ac03956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222269#discussion_r1142873622
X-GitHub-Login: emilylange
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

Can you please put this in `options.services.gitea.settings` as a new option with `default = false;` instead?
