From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] aflplusplus: 2.64c -> 4.05c
Date: Tue, 07 Feb 2023 19:02:44 +0000
Message-ID: <211189.rc1099080855@nixpkgs.nixlore.dev>
In-Reply-To: <211189.patch.22cfceed3dba@nixpkgs.nixlore.dev>
References: <211189@nixpkgs.nixlore.dev> <211189.patch.22cfceed3dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211189#discussion_r1099080855
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
> @@ -105,17 +97,25 @@ let
> [...]
> +        --replace '../libcompcov.so' '`$out/bin/get-afl-qemu-libcompcov-so`'
> +      substituteInPlace test/test-libextensions.sh \
>          --replace '../libdislocator.so' '`$out/bin/get-libdislocator-so`' \
>          --replace '../libtokencap.so' '`$out/bin/get-libtokencap-so`'
> -      perl -pi -e 's|(?<!\.)(?<!-I)(\.\./)([^\s\/]+?)(?<!\.c)(?<!\.s?o)(?=\s)|\$out/bin/\2|g' test/test.sh
> -      cd test && ./test.sh
> +      substituteInPlace test/test-llvm.sh \
> +        --replace '../afl-cmin.bash' '`$out/bin/get-libdislocator-so`' \

Copy paste error :)
