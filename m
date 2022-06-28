From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Tue, 28 Jun 2022 20:00:29 +0000
Message-ID: <174557.rc908890333@nixpkgs.nixlore.dev>
In-Reply-To: <174557.patch.a33e33bc66a8@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev> <174557.patch.a33e33bc66a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557#discussion_r908890333
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -19,6 +19,9 @@
>  # path to go.mod and go.sum directory
>  , modRoot ? "./"
>  
> +# Flags forwarded to the `go mod` call site.
> +, goModFlags ? []

Don't need to introduce another specific flag, use `NIX_DEBUG` which is intended for this and is already used here.

https://github.com/NixOS/nixpkgs/blob/32c523914fdb8bf9cc7912b1eba023a8daaae2e8/pkgs/development/go-modules/generic/default.nix#L208-L210
