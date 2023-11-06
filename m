From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy: service after network.target -> network-online.target
Date: Mon, 06 Nov 2023 11:51:55 +0000
Message-ID: <249521.rc1383212466@nixpkgs.nixlore.dev>
In-Reply-To: <249521.rc1383203421@nixpkgs.nixlore.dev>
References: <249521@nixpkgs.nixlore.dev> <249521.rc1383203421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249521#discussion_r1383212466
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -579,7 +579,7 @@ in
>        description = "OAuth2 Proxy";
>        path = [ cfg.package ];
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      after = [ "network-online.target" ];

Ah this will be fixed by https://github.com/NixOS/nixpkgs/pull/258680
