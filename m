From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadowsocks: add test without plugin
Date: Tue, 08 Sep 2020 22:19:29 +0000
Message-ID: <97478.rc485226555@nixpkgs.nixlore.dev>
In-Reply-To: <97478.patch.085b1b9f9162@nixpkgs.nixlore.dev>
References: <97478@nixpkgs.nixlore.dev> <97478.patch.085b1b9f9162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97478#discussion_r485226555
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -129,7 +147,7 @@ in
>        description = "shadowsocks-libev Daemon";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.shadowsocks-libev cfg.plugin ] ++ optional (cfg.passwordFile != null) pkgs.jq;
> +      path = [ pkgs.shadowsocks-libev ] ++ optional (cfg.plugin != null) cfg.plugin ++ optional (cfg.passwordFile != null) pkgs.jq;

This should fix https://github.com/NixOS/nixpkgs/pull/96127#issuecomment-688849348
