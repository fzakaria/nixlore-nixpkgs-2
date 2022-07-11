From: "christian-burger" <christian-burger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 11 Jul 2022 09:39:26 +0000
Message-ID: <176557.rc917737259@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r917737259
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,64 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +```nix
> +  hostname = runTest { imports = [ ./hostname.nix ]; defaults.networking.firewall.enable = false; };
> +```
> +
> +You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
> +
> +```shell
> +nix-build -A nixosTests.mytest

As a beginner, one sometimes misses the intricacies, that are very obvious to veteran maintainers. I might probably execute the given command to run tests at first in `nixpkgs/nixos/tests` (because I just edited `all-tests.nix` there) or `nixpkgs/nixos/` (because I added a test to NixOS), being befuddled by the error messages, before running it in `nixpkgs/` itself, where it actually works.

```suggestion
cd /my/git/clone/of/nixpkgs
nix-build -A nixosTests.mytest
```
