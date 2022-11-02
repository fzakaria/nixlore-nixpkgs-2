From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Wed, 02 Nov 2022 14:23:18 +0000
Message-ID: <109643.rc1011841642@nixpkgs.nixlore.dev>
In-Reply-To: <109643.rc1009494460@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev> <109643.rc1009494460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643#discussion_r1011841642
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -195,9 +385,39 @@ in
>                };
>              });
>            };
> +
> +          netns = mkOption {
> +            default = true;

@pborzenkov good catch, thanks!
- [X] Fix invalid `netns.default`.
- [X] Fix [incorrect](https://github.com/NixOS/nixpkgs/pull/187905) option aliasing by using `mkAliasAndWrapDefsWithPriority` instead of `mkAliasDefinitions`.
