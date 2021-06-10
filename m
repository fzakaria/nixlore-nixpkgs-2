From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Thu, 10 Jun 2021 07:31:30 +0000
Message-ID: <126289.rc648923679@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r648923679
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
> @@ -28,7 +28,9 @@ in {
>  
>        # "nix-ccache --show-stats" and "nix-ccache --clear"
>        security.wrappers.nix-ccache = {
> +        owner = "nobody";

We should have a dedicated user - not a shared "nobody" user.
