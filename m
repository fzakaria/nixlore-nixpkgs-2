From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Wed, 20 Apr 2022 10:53:21 +0000
Message-ID: <162082.rc853998822@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc851235769@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc851235769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r853998822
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

> What that config is the default config?

I don't understand your question, could you rephrase?

> You should be able to use the package without the module.

It is possible. Just [create a configuration](https://git.freesoftwareextremist.com/bloat/tree/README#n18) (whether you pick the template from upstream or from the store path is irrelevant, as you'll probably have to edit it anyway) and run the program
