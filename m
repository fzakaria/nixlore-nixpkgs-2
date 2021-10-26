From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 26 Oct 2021 20:15:29 +0000
Message-ID: <141189.rc736885249@nixpkgs.nixlore.dev>
In-Reply-To: <141189.rc736875147@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.rc736875147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r736885249
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -1,16 +1,23 @@
> [...]
>      inherit (stdenv.hostPlatform) system;
>    };
> +  version = builtins.replaceStrings [ "\n" ] [ "" ] (builtins.readFile ./REVISION);
>  in
> -ourNodePackages."${packageName}".override {
> +ourNodePackages.package.override {
> +
>    pname = "matrix-appservice-irc";

Btw.: it took me more time to figure out what this diff does than it would have for you to write it down. Providing inline code suggestions is cool and all, but it's still worth losing a word or two on the the what and why.
