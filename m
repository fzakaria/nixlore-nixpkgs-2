From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Mon, 18 Dec 2023 23:54:34 +0000
Message-ID: <251687.c1861874476@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1861874476
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some findings:
* Websockets don't seem to get used / configured with the simplified Nginx config. I went to check in the setup on the Debian server I did last week and there's no configuration of websockets whatsoever yet Cryptpad works just fine (in page updates, notifications, all working). And I followed the official documentation for that install.
* You can't have two virtualhosts with ACME for Cryptpad because that will generate two separate certificates. It's in the Cryptpad docs somewhere but you must generate 1 certificate with multiple names. There is an easy way to fix that using [useACMEhost](https://search.nixos.org/options?channel=23.11&show=services.nginx.virtualHosts.%3Cname%3E.useACMEHost&from=0&size=50&sort=relevance&type=packages&query=useACMEhost) though.
* Use of `ssl_dhparam` in nginx config should be checked / compared with what is done in [sslDhparam](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-servers/nginx/default.nix)
* Use of `resolver` in nginx config should be checked / compared with what is done in [resolver](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-servers/nginx/default.nix)
* ...

From what I understand in https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md it seems like the idea is to have as few settings available as possible. I like that idea. There's not much Cryptpad needs to get going, so fewer options better. I wouldn't go as far as to create a webserver config abstraction to support other webservers. I generally prefer to stick to using what upstream supports.
