From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Mon, 07 Nov 2022 17:58:33 +0000
Message-ID: <194345.rc1015735473@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1009413693@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1009413693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1015735473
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

Okay, I've figured out how to make a nice robust test! This is ready for another look now.
