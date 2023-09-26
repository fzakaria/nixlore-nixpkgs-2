From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:49:13 +0000
Message-ID: <254813.rc1337584292@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337547906@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337547906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337584292
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +            type = path;
> +            description = "Path to a file containing the public key of the local Rosenpass peer. Generate this by running {command}`rosenpass gen-keys`.";
> +          };
> +
> +          secret_key = mkOption {
> +            type = path;
> +            description = "Path to a file containing the secret key of the local Rosenpass peer. Generate this by running {command}`rosenpass gen-keys`.";
> +          };

I thought that `lib.mdDoc` is just the identity function and no longer used: https://github.com/NixOS/nixpkgs/blob/8ab2b1221df4ffaafe779f7c2e4880977695d8d5/lib/options.nix#L346-L349

Please explain why it should be added.
