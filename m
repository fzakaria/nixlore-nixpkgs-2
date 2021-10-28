From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Thu, 28 Oct 2021 20:37:53 +0000
Message-ID: <137707.rc738758383@nixpkgs.nixlore.dev>
In-Reply-To: <137707.rc737783504@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.rc737783504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r738758383
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
> @@ -0,0 +1,157 @@
> [...]
> +, zstd
> +, arrow-testing
> +, parquet-testing
> +, arrow-jemalloc
> +, arrow-mimalloc
> +, version
> +, srcHash
> +, ...

This is necessary. Without it nix throws an error:
```
❯ nix-build -A arrow-cpp_4
error: anonymous function at /home/skainswo/dev/nixpkgs/pkgs/development/libraries/arrow-cpp/generic.nix:1:1 called with unexpected argument 'callPackage', at /home/skainswo/dev/nixpkgs/lib/customisation.nix:69:16
```
