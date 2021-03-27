From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 09:47:37 +0000
Message-ID: <112477.rc602697672@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602145574@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602697672
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +, ...
> +}@attrs:
> +let
> +  overridable = builtins.removeAttrs attrs [ "compileFlags" ];
> +
> +in
> +stdenv.mkDerivation (overridable // {
> +  dontStrip = true;

Here are my results, without stripping here is 
```
❯ nix path-info -S ./result
/nix/store/fxzn5apn67lzd9gld9sgz82r3nmlk4n1-union-0.0.1   395793768
```
removing the `dontStrip = true`, here is what I get
```
/nix/store/qngs2vdzzj3claxbji2w96prrhgpjh1n-union-0.0.1   395791768
```
I can confirm the stripping ran since I have the additional line
```
strip is /nix/store/vvqjg5dk383chp7bsyhkkvxyv45yipfh-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qngs2vdzzj3claxbji2w96prrhgpjh1n-union-0.0.1/lib  /nix/store/qngs2vdzzj3claxbji2w96prrhgpjh1n-union-0.0.1/bin
```

I have to say i don't understand why the stripping didn't work. Perhaps it's to do with the fact that the default stripper doesn't know how to strip a release binary.

I'm open if you have other suggestions, but otherwise I would say that we should leave it.

@SuperSandro2000 let me know.
