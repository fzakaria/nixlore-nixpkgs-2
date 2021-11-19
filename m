From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Fri, 19 Nov 2021 18:25:33 +0000
Message-ID: <146623.rc753424145@nixpkgs.nixlore.dev>
In-Reply-To: <146623@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753424145
X-GitHub-Login: lucasew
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

Create an extra option for flag list then use that with the rest of the options then you can unwrap that list all at once on the command.
