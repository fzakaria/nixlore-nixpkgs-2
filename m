From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bloop: 1.3.4 -> 1.4.1
Date: Fri, 26 Jun 2020 20:41:21 +0000
Message-ID: <89359.rc446400074@nixpkgs.nixlore.dev>
In-Reply-To: <89359.patch.e7dc75e08783@nixpkgs.nixlore.dev>
References: <89359@nixpkgs.nixlore.dev> <89359.patch.e7dc75e08783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89359#discussion_r446400074
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,72 +1,75 @@
> [...]
> +    cp ${bloop-coursier}/bloop $out/bloop
> +    ln -s ${bloop-coursier}/.bloop.aux $out/.bloop.aux
> +    ln -s $out/bloop $out/bin/bloop
>  
> -    ln -s ${server}/bin/blp-server $out/blp-server
> -    ln -s ${zsh} $out/share/zsh/site-functions/_bloop
> +    # patch the bloop launcher so that it works when symlinked
> +    sed "s|\$(dirname \"\$0\")|$out|" -i $out/bloop

nitpicking/optional: this keeps the `$(cd "$out" ; pwd)` part, and could be replaced wider I'd think... in my version I had `#\$(cd "\$(dirname "\$0")"; pwd)/.bloop.aux#'"$out"'/bin/.bloop.aux#`
