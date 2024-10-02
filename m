From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Add systemd startup notification
Date: Wed, 02 Oct 2024 12:29:12 +0000
Message-ID: <250638.c2388522247@nixpkgs.nixlore.dev>
In-Reply-To: <250638@nixpkgs.nixlore.dev>
References: <250638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250638#issuecomment-2388522247
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only applicable if keycloak runs on the same machine as oauth2-proxy.

Similarly, if you use another oidc provider running on the same machine, it also might not find `.well-known/openid-configuration`.

I'd prefer we wouldn't encode such assumptions in.

It's easy to explicitly add the dependency in downstream machine configuration, and much harder to explicitly remove the assumption where it doesn't hold true.
