From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Mon, 31 Oct 2022 13:25:08 +0000
Message-ID: <194345.rc1009415830@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1009413693@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1009413693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1009415830
X-GitHub-Login: roberth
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

`hello.inputDerivation` will be unnecessary. We don't really need to build anything to prove that the cache works.
