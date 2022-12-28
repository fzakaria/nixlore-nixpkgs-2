From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0 -> 1.1.1
Date: Wed, 28 Dec 2022 08:47:16 +0000
Message-ID: <208043.rc1058166501@nixpkgs.nixlore.dev>
In-Reply-To: <208043.patch.ec620f71b7f3@nixpkgs.nixlore.dev>
References: <208043@nixpkgs.nixlore.dev> <208043.patch.ec620f71b7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208043#discussion_r1058166501
X-GitHub-Login: tazjin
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

Is there an upstream issue you filed for this? If yes, might be useful to link it here to track that
