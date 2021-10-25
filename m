From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Mon, 25 Oct 2021 00:23:05 +0000
Message-ID: <141649.rc735193896@nixpkgs.nixlore.dev>
In-Reply-To: <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
References: <141649@nixpkgs.nixlore.dev> <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141649#discussion_r735193896
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.xmrig = {
> +      wantedBy = [ "multi-target.target" ];
> +      after = [ "network.target" ];
> +      description = "XMRig Mining Software Service";
> +      serviceConfig = {

Please run this software as a non `root` user. Preferably add [`DynamicUser = true;`](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md#using-dynamicuser-for-declaring-users) to `serviceConfig`.
