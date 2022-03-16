From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-migration: dontCheck
Date: Wed, 16 Mar 2022 18:07:09 +0000
Message-ID: <164454.rc828307792@nixpkgs.nixlore.dev>
In-Reply-To: <164454@nixpkgs.nixlore.dev>
References: <164454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164454#discussion_r828307792
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -174,6 +174,7 @@ self: super: {
>    marquise = dontCheck super.marquise;                  # https://github.com/anchor/marquise/issues/69
>    memcached-binary = dontCheck super.memcached-binary;
>    msgpack-rpc = dontCheck super.msgpack-rpc;
> +  persistent-migration = dontCheck super.persistent-migration;

Can you move this into `configuration-nix.nix` and add a comment stating something along the lines of “Test suite needs a postgresql database”?

`configuration-common.nix` is used for workarounds that are expected to be temporary and `configuration-nix.nix` for things that we'll have to always do (because of the way the package / Nix work), as a rule of thumb
