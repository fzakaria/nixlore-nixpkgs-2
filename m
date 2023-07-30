From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Sun, 30 Jul 2023 20:30:31 +0000
Message-ID: <246188.rc1278615798@nixpkgs.nixlore.dev>
In-Reply-To: <246188.rc1278615103@nixpkgs.nixlore.dev>
References: <246188@nixpkgs.nixlore.dev> <246188.rc1278615103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246188#discussion_r1278615798
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -1,32 +1,76 @@
> [...]
> +
> +    # prune dependencies to production only
> +    yarn install --frozen-lockfile --offline --no-progress --non-interactive --ignore-scripts --production
> +    cp -r node_modules $out
> +
> +    # replace matrix-sdk-crypto-nodejs with nixos package
> +    rm -rv $out/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    ln -sv ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/node_modules/@matrix-org/

OTOH, their [Dockerfile](https://github.com/matrix-org/matrix-appservice-irc/blob/develop/Dockerfile) *does* copy `package.json` to the runtime image. Although, I don't see it imported anywhere.
