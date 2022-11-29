From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Tue, 29 Nov 2022 17:36:02 +0000
Message-ID: <202754.rc1035062084@nixpkgs.nixlore.dev>
In-Reply-To: <202754.patch.13f8179eb30f@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev> <202754.patch.13f8179eb30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#discussion_r1035062084
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -94,13 +128,19 @@ let
> [...]
>        rust.cargo
>        rust.rustc
>      ]);
>  
>      buildInputs = [
> +      curl
>        openssl
> +      libiconv

Is `libiconv` really needed on Linux? IIRC it's only needed on Darwin
