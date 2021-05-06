From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 12:07:10 +0000
Message-ID: <121895.rc627358544@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627312030@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627312030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627358544
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,111 @@
> [...]
> +      ];
> +    };
> +
> +    openFirewall = mkOption {
> +      default = true;
> +      description = "Whether to open the needed firewall ports.";
> +      type = types.bool;
> +    };

If I think about it: you would only block the firewall if you want to open ports manually (e.g. restrict them to certain IPs) and then it makes sense to just have one option globally instead of per tunnel. This service doesn't make any sense without opening ports, so I'll leave it as a global option.
