From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npmHooks.npmCheckHook: init
Date: Sun, 11 Dec 2022 23:58:20 +0000
Message-ID: <205234.rc1045320807@nixpkgs.nixlore.dev>
In-Reply-To: <205234.patch.4d7661f10c2d@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev> <205234.patch.4d7661f10c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234#discussion_r1045320807
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -24,6 +24,24 @@ buildNpmPackage rec {
> [...]
> +    cp -r --no-preserve=mode ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs node_modules/@matrix-org/
> +  '';
> +
> +  # ...but `npm pack` also checks its integrity/version...
> +  preInstall = ''
> +    touch node_modules/.package-lock.json
> +    sed -i "s/0.1.0-beta.2/0.1.0-beta.1/g" node_modules/@matrix-org/matrix-sdk-crypto-nodejs/package.json
> +  '';

Could we just shuffle the original directory into a hidden directory in `preCheck` and link in the crypto SDK, and then restore the original (now hidden) directory in `postCheck`?

Magic versions in a `sed` regex (unescaped) during `preInstall` seems like it would be brittle, so it would be nice to avoid it if you haven't tried something like the above yet
