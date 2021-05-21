From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 19:35:49 +0000
Message-ID: <123828.rc637180190@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc637176360@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc637176360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r637180190
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable (lib.mkMerge [
> +    {
> +      systemd.services.solanum = {
> +        description = "Solanum IRC daemon";
> +        wantedBy = [ "network.target" ];

WantedBy multi-user.target
After network.target

IMO
