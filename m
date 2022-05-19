From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Thu, 19 May 2022 13:42:26 +0000
Message-ID: <169105.rc877072734@nixpkgs.nixlore.dev>
In-Reply-To: <169105.rc873606715@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev> <169105.rc873606715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#discussion_r877072734
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
> @@ -0,0 +1,145 @@
> +import ./make-test-python.nix ({lib, pkgs, ...}:
> +let
> +  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''

https://github.com/NixOS/nixpkgs/tree/c48b9a8428d73a5f4d90ad22ca151e976cd8491a/nixos/tests/common/acme/server basically run it in its own derivation as you are here, then copy the results out and commit them
