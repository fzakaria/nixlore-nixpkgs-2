From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:24:40 +0000
Message-ID: <176557.rc932725206@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932725206
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,65 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +  hostname = runTest { imports = [ ./hostname.nix ]; defaults.networking.firewall.enable = false; };
> +```
> +
> +You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
> +
> +```shell
> +cd /my/git/clone/of/nixpkgs
> +nix-build -A nixosTests.mytest

It is a bit confusing that within the same example thread we use `hostname` and `mytest`.

```suggestion
You can run a test with attribute name `hostname` in `nixos/tests/all-tests.nix` by invoking:

```shell
cd /my/git/clone/of/nixpkgs
nix-build -A nixosTests.hostname
```

Alternatively use `mytest` consistently.
