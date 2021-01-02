From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Sat, 02 Jan 2021 12:29:41 +0000
Message-ID: <108010.rc550877297@nixpkgs.nixlore.dev>
In-Reply-To: <108010.patch.cfce2908bcf3@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev> <108010.patch.cfce2908bcf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#discussion_r550877297
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -222,6 +222,9 @@ self: super: {
>  
>    });
>  
> +  # The project by definition uses the network for tests.
> +  hnix-store-remote = dontCheck super.hnix-store-remote;

Not really needed - the tests are disabled by default due to their requirements (which and nix binaries) but don't need network access. All testing is done in namespace using temporary nix store and local nix-daemon.
