From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0 -> 1.1.1
Date: Wed, 28 Dec 2022 22:28:47 +0000
Message-ID: <208043.rc1058630752@nixpkgs.nixlore.dev>
In-Reply-To: <208043.rc1058166501@nixpkgs.nixlore.dev>
References: <208043@nixpkgs.nixlore.dev> <208043.rc1058166501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208043#discussion_r1058630752
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -18,6 +18,19 @@ buildGoModule rec {
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  preCheck = ''
> +    # Commit bf8d2a[*] moved test data used by TestVectors test from age's
> +    # repository to C2SP's CCTV repo.  Implementation attemps to download these
> +    # test time with `go mod download`, requiring network access.
> +    #
> +    # Temporarily disable this test while we try to work with the upstream to

I did have time to talk to Filippo yet.

Updated the PR to pull in the testdata from C2SP/CCTV@cfaa74dc42af as a derivation, patch the test to get the path to testdata from an environment variable.
