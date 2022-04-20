From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Wed, 20 Apr 2022 12:56:35 +0000
Message-ID: <162082.rc854100958@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc851235769@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc851235769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r854100958
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/share/bloat
> +    cp -r templates $out/share/bloat/templates
> +    cp -r static $out/share/bloat/static
> +    sed \
> +      -e "s%=templates%=$out/share/bloat/templates%g" \
> +      -e "s%=static%=$out/share/bloat/static%g"       \
> +      < bloat.conf > $out/share/bloat/bloat.conf.example
> +  '';

I _could_ do that, and it would be as simple as running `wrapProgram $out/bin/bloat --add-flags "-f $out/share/bloat/bloat.conf.example"` in `postInstall`, _and_ the user could even easily override it since only the last `-f` is used, but I think that's going a bit too far. This also prevents running the program without arguments to see the usage text. @SuperSandro2000 what do you think?
