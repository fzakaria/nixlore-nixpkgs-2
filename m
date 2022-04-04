From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:29:18 +0000
Message-ID: <166894.rc841981296@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841126894@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841126894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841981296
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +        in
> +        {
> +          ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
> +          User = "_envoy";
> +          Group = "_envoy";
> +          Restart = "no";
> +          CacheDirectory = "envoy";
> +          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

alright removed that
