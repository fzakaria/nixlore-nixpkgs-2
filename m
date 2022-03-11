From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Fri, 11 Mar 2022 20:47:28 +0000
Message-ID: <162593.rc825089397@nixpkgs.nixlore.dev>
In-Reply-To: <162593.rc818938973@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.rc818938973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r825089397
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
>      unzip $out/lib/javafx-web-17.0.1-linux.jar libjfxwebkit.so -d $out/lib/
>  
>      wrapProgram $out/bin/JabRef \
> -      --prefix PATH : ${lib.makeBinPath [ xdg_utils ]} \
> +      --prefix PATH : ${lib.makeBinPath ([] ++ lib.optionals stdenv.isLinux [ xdg_utils ])} \

failed on aarch64-linux

```
hash mismatch in fixed-output derivation '/nix/store/xbjz0lgg8aqrp508yn84zgbxl92yh4wc-jabref-deps-5.5':
  wanted: sha256:1k56wcjxxmfm3ghwamyyw1ris3qnqhi6xaw1qzqbfnvzz3bwa12m
  got:    sha256:0054qdaq2cwpvjg96hv88imfh9ppjqcm23k2wgah411f5rc9blzn
```

maybe make deps a function to generate one deps-derivation per platform (by mapping it over a list of platform-hash-tuples)
