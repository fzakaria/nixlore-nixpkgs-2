From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 01 Nov 2022 21:21:31 +0000
Message-ID: <194345.rc1010913777@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1009413693@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1009413693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1010913777
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
> @@ -0,0 +1,31 @@
> [...]
> +      system.extraDependencies = with pkgs; [hello.inputDerivation];
> +      nix.extraOptions = ''
> +        experimental-features = nix-command
> +      '';
> +    };
> +
> +  testScript = ''
> +    machine.succeed("nix-build -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }' -o /tmp/cache")

It does not work without `hello.inputDerivation` because some dependencies aren't present, and it tries to hit a cache over the network and fails. I was able to remove `hello` though.

I've improved the tests in a couple ways in the latest commits.

If we want to have a really solid test, I think the thing to do is
1) Start the VM and build the cache
2) Remove all paths like `/nix/store/...hello-...` from the store. (I wasn't able to figure out how to remove these since they're GC roots of the NixOS system, do you know how?)
3) Build using the cache and ensure a `/nix/store/...hello-...` path now exists.
