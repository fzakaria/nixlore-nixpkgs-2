From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Tue, 02 Jun 2020 19:16:58 +0000
Message-ID: <89324.rc434119681@nixpkgs.nixlore.dev>
In-Reply-To: <89324.rc433455881@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev> <89324.rc433455881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#discussion_r434119681
X-GitHub-Login: pbogdan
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

`remove-references-to` expects to be passed `-t` option to specify what reference(s) should be removed. Tho it does use `sed` itself under the hood to clear out the references so... :-D. In any case I'm more worried about replacing symbols in a binary file / object with something that does not match the exact same length, I would be surprised if that didn't corrupt it (something `remove-references-to` takes care of for you).
