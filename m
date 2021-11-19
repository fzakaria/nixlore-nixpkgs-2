From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Fri, 19 Nov 2021 18:37:19 +0000
Message-ID: <146623.rc753431099@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc753424145@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc753424145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753431099
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/p2pool.nix b/nixos/modules/services/misc/p2pool.nix
> @@ -0,0 +1,184 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.p2pool = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      description = "P2Pool Mining Software";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.p2pool}/bin/p2pool \

I used this service as an example: https://github.com/NixOS/nixpkgs/blob/40bb731ec71bdd7e85ae8c00208d90042e98ce21/nixos/modules/services/networking/monero.nix

Do you think it's worth it creating a new list for this?
