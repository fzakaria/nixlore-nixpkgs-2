From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Mon, 01 Jun 2020 20:26:54 +0000
Message-ID: <89324.rc433470507@nixpkgs.nixlore.dev>
In-Reply-To: <89324.rc433455881@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev> <89324.rc433455881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#discussion_r433470507
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libgme/default.nix b/pkgs/development/libraries/audio/libgme/default.nix
> @@ -21,4 +21,12 @@ in stdenv.mkDerivation {
> [...]
> +
> +  # It used to reference it, in the past, but thanks to the postFixup hook, now
> +  # it doesn't
> +  disallowedReferences = [ gcc-unwrapped ];
> +
> +  postFixup = ''
> +    sed -i 's,${gcc-unwrapped},/gcc,g' "$(readlink -f $out/lib/libgme.so)"
> +  '';

Yea I tried this:

```nix
    ${removeReferencesTo}/bin/remove-references-to ${gcc-unwrapped} "$(readlink $out/lib/libgme.so)"
```

but it just didn't work... It also didn't work with it in the `nativeBuildInputs`.
