From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.46.0 -> 1.47.0
Date: Mon, 12 Oct 2020 15:42:19 +0000
Message-ID: <100038.rc503380742@nixpkgs.nixlore.dev>
In-Reply-To: <100038.patch.75ead1b43a0d@nixpkgs.nixlore.dev>
References: <100038@nixpkgs.nixlore.dev> <100038.patch.75ead1b43a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100038#discussion_r503380742
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -46,6 +46,12 @@ rec {
> [...]
> +        # rustc bootstrap needs libz starting from 1.46
> +        ''
> +          ln -s ${zlib}/lib/libz.so.1 $out/lib/libz.so.1
> +          ln -s ${zlib}/lib/libz.so $out/lib/libz.so
> +        ''}
>          patchelf \
>            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
>            "$out/bin/rustdoc"

What you have now still introduces a blank line, however, I would do
```suggestion
        patchelf \
          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
          "$out/bin/rustc"
      '' + optionalString (stdenv.lib.versionAtLeast version "1.46") 
        # rustc bootstrap needs libz starting from 1.46
        ''
          ln -s ${zlib}/lib/libz.so.1 $out/lib/libz.so.1
          ln -s ${zlib}/lib/libz.so $out/lib/libz.so
        ''
      + ''
        patchelf \
          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
          "$out/bin/rustdoc"
```

and then parens around the all concatenated thing (which I cannot include in the suggestion, sadly).
