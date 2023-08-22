From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Tue, 22 Aug 2023 05:13:44 +0000
Message-ID: <248172.rc1300936713@nixpkgs.nixlore.dev>
In-Reply-To: <248172.rc1300910389@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.rc1300910389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1300936713
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # see https://github.com/bwa-mem2/bwa-mem2/issues/93
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    sed -i "s#extern errno_t memset_s#//xxx extern errno_t memset_s#g" ext/safestringlib/include/safe_mem_lib.h
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/include/safe_mem_lib.h
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset16_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset32_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/memset_s.c
> +    sed -i 's/memset_s/memset8_s/g' ext/safestringlib/safeclib/wmemset_s.c

ah yes I think I took that from either the homebrew or conda recipe. I'm trying to follow what was suggested in the original issue, so the opposite removing commenting out the extern line. We'll see if that compiles.
