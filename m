From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.hpack-dhall
Date: Sat, 10 Oct 2020 22:25:45 +0000
Message-ID: <99926.rc502838807@nixpkgs.nixlore.dev>
In-Reply-To: <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
References: <99926@nixpkgs.nixlore.dev> <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99926#discussion_r502838807
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1471,6 +1476,9 @@ self: super: {
>      url = "https://github.com/jaspervdj/stylish-haskell/commit/9550aa1cd177aa6fe271d075177109d66a79e67f.patch";
>      sha256 = "1ffnbd2s4fx0ylnnlcyyag119yxb32p5r20b38l39lsa0jwv229f";
>    });
> +
> +  # The test suite attempts to read `/etc/resolv.conf`, which doesn't work in the sandbox.
> +  domain-auth = dontCheck super.domain-auth;

This override belongs in the configuration-nix.nix
