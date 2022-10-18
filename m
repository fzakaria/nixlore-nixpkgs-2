From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changedetection-io: init at 0.39.20.4
Date: Tue, 18 Oct 2022 05:45:18 +0000
Message-ID: <196488.rc997741269@nixpkgs.nixlore.dev>
In-Reply-To: <196488.patch.c9aab9ba9737@nixpkgs.nixlore.dev>
References: <196488@nixpkgs.nixlore.dev> <196488.patch.c9aab9ba9737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196488#discussion_r997741269
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
> @@ -0,0 +1,216 @@
> [...]
> +    in {
> +      services.changedetection-io = {
> +        wantedBy = [ "mutli-user.target" ];
> +        after = [ "network.target" ];
> +        preStart = ''
> +          mkdir -p ${cfg.datastorePath}
> +        '';
> +        serviceConfig = {

Does this not work with `ProtectSystem` and `ProtectHome`?
