From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Mon, 31 Oct 2022 14:36:41 +0000
Message-ID: <109643.rc1009494460@nixpkgs.nixlore.dev>
In-Reply-To: <109643.patch.be9a761ea7cb@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev> <109643.patch.be9a761ea7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643#discussion_r1009494460
X-GitHub-Login: pborzenkov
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

I've been testing this PR with and without network namespaces. Works great.
One comment, this should probably default to `null` instead of `true`.
