From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 16:20:03 +0000
Message-ID: <197699.rc1004698664@nixpkgs.nixlore.dev>
In-Reply-To: <197699.rc1004683487@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev> <197699.rc1004683487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#discussion_r1004698664
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -23,9 +23,15 @@ ourNodePackages.package.override {
> [...]
> +    npm run build
> +  '';
> +
>    postInstall = ''
>      makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-irc" \
>        --add-flags "$out/lib/node_modules/matrix-appservice-irc/app.js"
> +
> +      cp -rv ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/lib/node_modules/matrix-appservice-irc/node_modules/@matrix-org/

I suspect it would have, but not sure if it really matters all too much unless you're building the package yourself.
