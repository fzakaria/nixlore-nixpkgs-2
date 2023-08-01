From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-23.05] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Tue, 01 Aug 2023 00:05:45 +0000
Message-ID: <246344.rc1279991613@nixpkgs.nixlore.dev>
In-Reply-To: <246344.patch.f7291a8ee0d7@nixpkgs.nixlore.dev>
References: <246344@nixpkgs.nixlore.dev> <246344.patch.f7291a8ee0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246344#discussion_r1279991613
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -1,32 +1,79 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp app.js config.schema.yml $out

Needs to copy package.json, maybe yarn.lock as well. Else the following happens during startup:

> ERROR:CLI Error: Could not find package.json up from /nix/store/qvpjwskw6j9n4g8749snwj5b6nk9xsb1-matrix-appservice-irc-1.0.1/bin/matrix-appservice-irc
