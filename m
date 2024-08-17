From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 17 Aug 2024 14:54:18 +0000
Message-ID: <222407.rc1720788172@nixpkgs.nixlore.dev>
In-Reply-To: <222407.rc1719974927@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.rc1719974927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1720788172
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -126,7 +142,7 @@ stdenv.mkDerivation ({
>    # derivation. Next, patch the first line to use the escript that will be
>    # built during the build phase of this derivation. Finally, building the
>    # documentation requires the erlang-logo.png asset.
> -  preConfigure = ''
> +  preConfigure = optionals (lib.strings.versionOlder version "22.0") ''

nixpkgs doesn't support anything older than 24, so this section is removed.
