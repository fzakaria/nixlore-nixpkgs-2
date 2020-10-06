From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Tue, 06 Oct 2020 16:49:16 +0000
Message-ID: <93450.rc500448497@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500105762@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500105762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500448497
X-GitHub-Login: ardumont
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

beats me, I'm not the one designing mediatomb/gerbera...
Also, note that I'm keeping the existing behavior... ¯\_(ツ)_/¯
