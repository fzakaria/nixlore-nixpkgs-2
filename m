From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 09 Mar 2022 04:38:23 +0000
Message-ID: <161158.rc822279978@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc822255745@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc822255745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r822279978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -64,6 +64,30 @@
> [...]
> +    #(x: lib.trivial.pipe x [ (x: builtins.removeAttrs x [ "_type" ]) lib.systems.parse.mkSystem ])
> +      (parsed // {
> +        abi = {
> +          gnu = lib.systems.parse.abis.musl;
> +          gnueabi = lib.systems.parse.abis.musleabi;
> +          gnueabihf = lib.systems.parse.abis.musleabihf;
> +          musleabi = lib.systems.parse.abis.musleabi;
> +          musleabihf = lib.systems.parse.abis.musleabihf;

Done
