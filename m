From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Thu, 30 Dec 2021 23:33:50 +0000
Message-ID: <140364.rc776891352@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r776891352
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -0,0 +1,67 @@
> [...]
> +    jre = result;
> +    home = result;
> +  };
> +
> +  meta = with lib; {
> +    license = licenses.gpl2Classpath;
> +    description = "${brand-name}, prebuilt OpenJDK binary";
> +    platforms = [ "x86_64-darwin" ]; # some inherit jre.meta.platforms

On an aarch64 Mac this causes unsupported-platform errors for me:
```
error: Package ‘temurin-bin-17.0.1’ in /nix/store/2amg850cxgs627bix28nm0m5zq4fv38k-source/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix:60 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```

I tested around a bit and came to this solution: https://github.com/taku0/nixpkgs/compare/temurin-17...pmenke-de:pmenke-de_temurin-17

Maybe some of these adaptions could be used in this PR.
I'm not 100% sure on the `meta.platforms` end of things though, as I don't know how this works, when the same-named package is built from different sources on different platforms. Should `meta.platforms` list all theoretically supported platforms in this case, or should it only list the specific platform(s), this specific instance of the package runs on?
