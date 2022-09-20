From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.1
Date: Tue, 20 Sep 2022 13:59:12 +0000
Message-ID: <191973.rc975403722@nixpkgs.nixlore.dev>
In-Reply-To: <191973.patch.c5ee4613f6ec@nixpkgs.nixlore.dev>
References: <191973@nixpkgs.nixlore.dev> <191973.patch.c5ee4613f6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191973#discussion_r975403722
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/keydb/default.nix b/pkgs/servers/nosql/keydb/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "snapchat";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-00Dx6GRAXVpJUXhu4kjsVCEsoN615vhGvc7+gViERqI=";
> +  };
> +

Fix cross-compilation (`pkgsCross.aarch64-multiplatform.keydb`):
```suggestion
  postPatch = ''
    substituteInPlace deps/lua/src/Makefile \
      --replace "ar rcu" "${stdenv.cc.targetPrefix}ar rcu"
    substituteInPlace src/Makefile \
      --replace "as --64 -g" "${stdenv.cc.targetPrefix}as --64 -g"
    substituteInPlace deps/Makefile \
      --replace "cd jemalloc && ./configure" "cd jemalloc && ./configure --host=${stdenv.buildPlatform.config}"
  '';

```
It would be better to make a proper PR to upstream and use `fetchpatch` here.
