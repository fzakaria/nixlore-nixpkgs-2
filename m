From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Mon, 13 Nov 2023 16:16:32 +0000
Message-ID: <251950.rc1391339777@nixpkgs.nixlore.dev>
In-Reply-To: <251950.patch.c82195d9e82b@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev> <251950.patch.c82195d9e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#discussion_r1391339777
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/remote-postgresql.nix b/nixos/tests/web-apps/mastodon/remote-postgresql.nix
> @@ -69,18 +71,14 @@ in
>              tryFiles = "$uri @proxy";
>            };
>            locations."@proxy" = {
> -            proxyPass = "http://192.168.2.201:55001";
> -            proxyWebsockets = true;
> -          };
> -          locations."/api/v1/streaming/" = {

For anybody wondering: Yes this was removed without adequate replacement. The test still succeeds and in fact it was never testing the old streaming anyway, due to a wrong port number (55002 instead of 55000).
