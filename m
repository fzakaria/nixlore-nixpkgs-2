From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Wed, 02 Mar 2022 12:24:53 +0000
Message-ID: <161838.rc817641449@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r817641449
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -667,15 +716,79 @@ import ./make-test-python.nix ({ pkgs, ...} : {
> [...]
>          assert_lacks(out, "\nwould start the following units:")
> -        assert_lacks(out, "as well:")
> +
> +    with subtest("socket-activated services"):
> +        # Socket-activated services don't get started, just the socket
> +        machine.fail("[ -S /run/test.sock ]")
> +        out = switch_to_specialisation("${machine}", "simple-socket")
> +        # assert_lacks(out, "stopping the following units:") nobody cares

```suggestion
        # assert_lacks(out, "stopping the following units:") not relevant
```
