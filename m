From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Fri, 17 Jul 2020 22:44:03 +0000
Message-ID: <91758.rc456703764@nixpkgs.nixlore.dev>
In-Reply-To: <91758.rc456139538@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.rc456139538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r456703764
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,78 +1,92 @@
> [...]
> +    outputHash     = if stdenv.isLinux && stdenv.isx86_64 then "1ncl34f39mvk0zb5jl1l77cwjdg3xfnhjxbzz11pdfqw0d7wqywj"
> +                     else if stdenv.isDarwin && stdenv.isx86_64 then "06c885w088yvh8l1r1jbrz0549gx2xvc8xr6rlxy6y27jk5655p2"
> +                     else throw "unsupported platform";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ] ;
> +  phases = [ "installPhase" "fixupPhase" ];
> +  buildInputs = [ stdenv.cc.cc.lib zlib ] ;

as with most things with nix, there's a way to do anything, it's just how much pain is it to introduce flexibility. I guess you could pass `jre` to this derivation, and then just say:
```
  bloop = callPackage ../.. {
    jre = openjdkXX.jre;
  };
```
and then if you want to change it, then you would do something like:
```
  bloop.override { jre = blah.jre; };
```
