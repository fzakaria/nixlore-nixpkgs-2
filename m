From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amd.sev: init
Date: Mon, 25 Jul 2022 18:29:02 +0000
Message-ID: <181079.rc929178699@nixpkgs.nixlore.dev>
In-Reply-To: <181079.patch.191f777c4af4@nixpkgs.nixlore.dev>
References: <181079@nixpkgs.nixlore.dev> <181079.patch.191f777c4af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181079#discussion_r929178699
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
> @@ -0,0 +1,51 @@
> [...]
> +          assertion = hasAttr cfg.user config.users.users;
> +          message = "Given user does not exist";
> +        }
> +        {
> +          assertion = (cfg.group == defaultGroup) || (hasAttr cfg.group config.users.groups);
> +          message = "Given group does not exist";
> +        }
> +      ];

I would suggest not to allow user to configure the user/group for this device and hardcode user/group here. It would make the module a lot simpler. In case of drastic changes like that needed I would say it would be easier for user to copy the module and apply the overrides.
