From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Tue, 19 Dec 2023 04:00:28 +0000
Message-ID: <254409.rc1430889385@nixpkgs.nixlore.dev>
In-Reply-To: <254409.rc1428811007@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.rc1428811007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1430889385
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -28,9 +46,61 @@ stdenv.mkDerivation rec {
>    installFlags = [ "DESTDIR=$(out)" ];
>  
>    postInstall = ''
> -    for f in lesspipe.sh lesscomplete; do
> -      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> -    done
> +    # resholve doesn't see strings in an array definition

Speaking very broadly, this is out in the ~10% of dynamic behavior that is likely to remain outside of resholve's purview. 

We can either either tell resholve the value of the variable at execution time, or it has to be capable of deriving it from the script. 

In order to derive it from the script itself, it basically needs to a full shell execution model in order to figure out what the values should be. This can seem trivial in very narrow cases, but a general solution is actually pretty tricky--the package-time and run-time environments can differ in complex  ways. resholve would basically need to evaluate the script comprehensively enough to both know what the value should be, _and_ be 100% confident that the runtime environment couldn't affect it.

In other words, it's only possible to peel off very thin slices of genuinely dynamic behavior within resholve. It might be able to address functions that execute `$N` or `$@` without any shifting or other variable-mutating shenanigans), but it gets tricky quickly beyond that point.
