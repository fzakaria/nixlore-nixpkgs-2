From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 12:03:44 +0000
Message-ID: <93450.rc500955949@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500105762@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500105762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500955949
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -108,46 +171,25 @@ let
> [...]
> -    </transcoding>
> +${transcodingConfig}
> +
>    </config>
> -  '';
> +'';
> +  defaultFirewallRules = {
> +    allowedUDPPorts = [ 1900 cfg.port ];

Alright. Just seemed odd that there is one configurable port and then another hardcoded one.
