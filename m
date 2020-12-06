From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.6.0 -> 0.7.1
Date: Sun, 06 Dec 2020 17:22:36 +0000
Message-ID: <105086.rc537084527@nixpkgs.nixlore.dev>
In-Reply-To: <105086.rc535702637@nixpkgs.nixlore.dev>
References: <105086@nixpkgs.nixlore.dev> <105086.rc535702637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105086#discussion_r537084527
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -21,12 +21,27 @@ llvmPackages.stdenv.mkDerivation rec {
> [...]
> -    export HOME=$TMPDIR;
> +    export HOME=$TMPDIR
>    '';
>  
>    checkPhase = ''
>      runHook preCheck
> -    ./zig test $src/test/stage1/behavior.zig
> +    ./zig build -Dskip-non-native \

This was still a WIP PR; I split the tests up line-by-line because I was planning to disable them to track down which one was failing, and I needed to transfer them from one computer to another. I'm not sure on the general NixOS policy on skipping release tests, hence I left them in. IMO it's probably worth running them because binary caches exist and it feels safer.
