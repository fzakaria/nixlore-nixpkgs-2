From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:52:27 +0000
Message-ID: <250792.rc1335140337@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1335140337
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    systemd.services =
> +      let
> +        mkBase = component: rec {
> +          description = "RKVM ${component}";
> +          wantedBy = [ "multi-user.target" ];
> +          after = [ "network-online.target" ];
> +          wants = after;

The server and client services have different dependencies for network(-online).target.

Check my upstream fix [PR](https://github.com/htrefil/rkvm/pull/48) for more info.
