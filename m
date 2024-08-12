From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 19:26:08 +0000
Message-ID: <163583.rc1714269565@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc982824592@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc982824592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714269565
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    mkdir -p $out/{bin,lib/funkin}
> +    cp -R export/release/linux/bin/* $out/lib/funkin/
> +    for so in $out/lib/funkin/{Funkin,lime.ndll}; do
> +      $STRIP -s $so
> +    done
> +    wrapProgram $out/lib/funkin/Funkin \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \

I may be lacking the context but

- Accidentally, this might work because, I think, string interpolation is actually being applied to the `HostTarget` variants of the packages.
- Otherwise, `${pkgsHostTarget[@]}` surely contain the right variants of packages (and include the propagated `.lib` outputs), but they must contain strictly _more_ than what you really need at runtime and
- that means you're inflating the runtime closure size; it really is better to find out what dependencies exactly are necessary and list them here as an argument to `makeLibraryPath`
