From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 16:17:42 +0000
Message-ID: <205636.rc1057769544@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1052254365@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1052254365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057769544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +          STNOUPGRADE = "yes";
> +          inherit (cfg);
> +        } // config.networking.proxy.envVars;
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "on-failure";
> +          SuccessExitStatus = "2 3 4";
> +          RestartForceExitStatus="3 4";

Syncthing probably served as a template in the original PR.

From a cursory glance at webhook, it seems like `0` is the success exit status and `1` is the only other one that I could find: https://github.com/adnanh/webhook/search?q=exit

![image](https://user-images.githubusercontent.com/2829538/209692975-c44d2eb2-399b-4e46-8df5-a38b010037f8.png)

I'll use those
