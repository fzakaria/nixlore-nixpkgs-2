From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 03:21:51 +0000
Message-ID: <98598.rc495521950@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495505412@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495505412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495521950
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,114 @@
> [...]
> -    # Remove impure system refs
> +    # Patching CMakeList to remove all the download code which will fail inside
> +    # the sandbox.
> +    sed -i -e '31,99d' lib/CMakeLists.txt
> +    substituteInPlace lib/CMakeLists.txt \
> +        --replace 'URL https://github.com/google/benchmark/archive/v1.5.0.tar.gz' \
> +                  'SOURCE_DIR gbenchmark-prefix/src/benchmark' \
> +        --replace 'https://github.com/google/googletest/archive/release-1.8.1.tar.gz' '${googletest}'

No longer needed as taken care of by the replacement patchfile
