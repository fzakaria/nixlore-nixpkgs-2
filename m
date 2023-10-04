From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:06:21 +0000
Message-ID: <250792.rc1345858881@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1335140337@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1335140337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345858881
X-GitHub-Login: ckiee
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

very nice catch! thank you (:
