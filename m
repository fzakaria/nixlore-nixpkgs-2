From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Tue, 29 Nov 2022 23:19:04 +0000
Message-ID: <202754.rc1035378351@nixpkgs.nixlore.dev>
In-Reply-To: <202754.rc1035062084@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev> <202754.rc1035062084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#discussion_r1035378351
X-GitHub-Login: thoughtpolice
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

Yes, we should move this into the darwin inputs.
