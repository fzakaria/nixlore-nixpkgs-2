From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/letsencrypt: Obtaining `extraDomainNames` certs fails if nginx default server is configured
Date: Sun, 10 Jul 2022 11:57:28 +0000
Message-ID: <180980.c1179714270@nixpkgs.nixlore.dev>
In-Reply-To: <180980@nixpkgs.nixlore.dev>
References: <180980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180980#issuecomment-1179714270
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the fix should be something like this:

The definition of a [`extraDomainNames`](https://github.com/NixOS/nixpkgs/blob/71d7a4c037dc4f3e98d5c4a81b941933cf5bf675/nixos/modules/security/acme/default.nix#L649) should result in the rendering of an `acmeLocation` block into `nginx.conf` as defined here:

https://github.com/NixOS/nixpkgs/blob/71d7a4c037dc4f3e98d5c4a81b941933cf5bf675/nixos/modules/services/web-servers/nginx/default.nix#L277
