From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 16:29:11 +0000
Message-ID: <250792.rc1346159368@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1346159368
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,167 @@
> [...]
> +        mkBase = component: rec {
> +          description = "RKVM ${component}";
> +          wantedBy = [ "multi-user.target" ];
> +          after = {
> +            server = [ "network.target" ];
> +            client = [ "network-online.target" ];
> +          }.${component};
> +          wants = after;

`network.target` should not be wanted by this service.  See `man systemd.special`.
