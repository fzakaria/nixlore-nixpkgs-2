From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 11 Jan 2022 09:03:29 +0000
Message-ID: <119942.rc781918708@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc781487060@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc781487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r781918708
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -305,6 +305,61 @@ The script will be usually run from the root of the Nixpkgs repository but you s
> [...]
> +Note that this does not use the `rec` keyword to reuse `withFeature` in `configureFlags`.
> +The `rec` keyword works at the syntax level and is unaware of overriding.
> +
> +Instead, the definition references `finalAttrs`, allowing users to change `withFeature`
> +consistently with `overrideAttrs`.
> +
> +`finalAttrs` also contains the attribute `public`, which represents the final package,
> +including the output paths, etc.

A new way of self-bootstrapping. Wouldn't recommend because this doesn't have cross compilation splicing support, but it's interesting. Maybe cross compilation splicing could be done via a function similar to `overrideAttrs`, invoked by the cross compilation code. I've played around with the idea of moving the code that improves the output attrs into a postcomposed function that would defined in the fixpoint to be overridable. Perhaps that would allow it, but the interaction between the `overrideAttrs` and such a function isn't easy to get right.

Anyway, for the curious:
```
stdenv.mkDerivation(finalAttrs: {
  name = "bootstrapper";
  nativeBuildInputs = [ finalAttrs.bootPkg ];
  bootPkg = finalAttrs.public.overrideAttrs (_: { bootPkg = null; });
  dontUnpack = true;
  installPhase = ''
    mkdir -p $out/bin
    if test -n "''${bootPkg}"; then
      $bootPkg/bin/boot "world" >$out/msg
    fi
    dollar='$'
    cat >$out/bin/boot <<EOF
    #!${runtimeShell}
    echo "Hello ''${dollar}1!"
    if test -e $out/msg; then
      echo "also"
      cat $out/msg
    fi
    EOF
    chmod a+x $out/bin/boot
  '';
})
```
```
$ ./result/bin/boot there
Hello there!
also
Hello world!
```
