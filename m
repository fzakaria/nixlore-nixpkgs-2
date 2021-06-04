From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix mysql alias deprecation breakage
Date: Fri, 04 Jun 2021 19:38:32 +0000
Message-ID: <125699.rc645808506@nixpkgs.nixlore.dev>
In-Reply-To: <125699.rc645730068@nixpkgs.nixlore.dev>
References: <125699@nixpkgs.nixlore.dev> <125699.rc645730068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125699#discussion_r645808506
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -181889,7 +181889,7 @@ self: {
>         testHaskellDepends = [ base bytestring hspec ];
>         description = "A low-level MySQL client library";
>         license = lib.licenses.bsd3;
> -     }) {inherit (pkgs) mysql;};
> +     }) {};

I see, I'll remove the change then. It actually seems to build fine without it anyway, so fixing it isn't urgent.
