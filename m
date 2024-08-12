From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 11:17:28 +0000
Message-ID: <163583.rc1713567394@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc982824592@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc982824592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1713567394
X-GitHub-Login: marius851000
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

What should I do instead? I see that used in a number of packages, and it seems to work fine
