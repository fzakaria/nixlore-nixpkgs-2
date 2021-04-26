From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 26 Apr 2021 07:12:40 +0000
Message-ID: <118037.rc620027899@nixpkgs.nixlore.dev>
In-Reply-To: <118037.rc611903930@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev> <118037.rc611903930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#discussion_r620027899
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -86,6 +87,14 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
>            # Default route should have "src <temporary address>" in it
>            client.succeed(f"ip r g ::2 | grep {ip}")
> 
> +      with subtest("disabling privacy extensions by default"):

While I agree that the duplication should be removed, it's a task I'd rather relegate to a separate PR.
