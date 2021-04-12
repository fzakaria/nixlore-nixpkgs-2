From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 12 Apr 2021 19:40:09 +0000
Message-ID: <118037.rc611903930@nixpkgs.nixlore.dev>
In-Reply-To: <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev> <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#discussion_r611903930
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -86,6 +87,14 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
>            # Default route should have "src <temporary address>" in it
>            client.succeed(f"ip r g ::2 | grep {ip}")
> 
> +      with subtest("disabling privacy extensions by default"):

I wasn't aware we had IPv6 tests: there is some duplication between `nixos/tests/ipv6.nix` and `nixos/tests/networking.nix`. I wrote a test for temporary addresses there that we should merge with this, maybe.
