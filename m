From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 15:18:46 +0000
Message-ID: <253995.rc1323206413@nixpkgs.nixlore.dev>
In-Reply-To: <253995.rc1323175853@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.rc1323175853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323206413
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,93 @@
> [...]
> +    in
> +    lib.mkIf cfg.enable {
> +      systemd.services = {
> +        frp = {
> +          wants = optionals isClient [ "network-online.target" ];
> +          after = if isClient then [ "network-online.target" ] else [ "network.target" ];
> +          wantedBy = [ "multi-user.target" ];
> +          description = "A fast reverse proxy ${cfg.role}";

Done
