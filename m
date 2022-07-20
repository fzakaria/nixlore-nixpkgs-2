From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:15:47 +0000
Message-ID: <162484.rc925736693@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892828030@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892828030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925736693
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      default = {
> +        ip-from-header = true;
> +        listeners = [{
> +          host = "*4";
> +          port = 81;
> +        }];
> +      };
> +      # root is required to function in nixos .

I set the capability by default, I also tried making keter run under a different user but it broke the setup, besides I think keter has some support for forking out processes as a different user.
