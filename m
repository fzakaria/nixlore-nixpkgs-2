From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 22 Nov 2022 14:48:14 +0000
Message-ID: <201562.rc1029425537@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1190134801@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1190134801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1029425537
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cfg = config.services.osquery;
> +  flags = import ./flags.nix { inherit cfg lib pkgs; };
> +in
> +{
> +  options.services.osquery = {
> +    enable = mkEnableOption (mdDoc "osqueryd daemon");
> +
> +    config = mkOption {

Naming nit: would we perhaps want `settings` (instead of `config`)? This is more consistent with most of nixpkgs (though less consistent with osquery; I think this is a reasonable tradeoff to make).
