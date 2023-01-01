From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:04:07 +0000
Message-ID: <208483.rc1059693286@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +      optionalList attrs.patches ++ lib.optional stdenv.isDarwin [
> +        ./pkgs/lmdb/darwin-fsync.patch
> +      ];
> +  });
> +  urbit = callPackage ./urbit.nix {
> +    inherit urbit-src libsigsegv curlUrbit h2o lmdb;
> +    inherit ent ca-bundle ivory-header murmur3 softfloat3 urcrypt;
> +  };

callPackage should be expanded to support this. Please take a look at other package sets to do this.
