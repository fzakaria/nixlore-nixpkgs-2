From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/jitsi: support JWT auth
Date: Tue, 27 Dec 2022 00:00:55 +0000
Message-ID: <207886.rc1057365039@nixpkgs.nixlore.dev>
In-Reply-To: <207886.patch.b36e6b46319f@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev> <207886.patch.b36e6b46319f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886#discussion_r1057365039
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
> @@ -16,7 +17,56 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +        virtualHosts."jwtserver" = {
> +          extraConfig = ''
> +            authentication = "token";
> +            allow_empty_token = false;
> +          '';
> +        };
> +      };
> +

This is the interface for enabling it, which I'm still cleaning up a bit.

I'm not completely sold right now because forgetting `authentication = "token";`  allows anonymous authentication again, so I may special-case 'token' authentication to add the needful to the extraConfigs.
