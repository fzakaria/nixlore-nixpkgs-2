From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.rustc build
Date: Sun, 17 Oct 2021 11:57:38 +0000
Message-ID: <141972.rc730403439@nixpkgs.nixlore.dev>
In-Reply-To: <141972.patch.5044a4d9b531@nixpkgs.nixlore.dev>
References: <141972@nixpkgs.nixlore.dev> <141972.patch.5044a4d9b531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141972#discussion_r730403439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -31,7 +32,8 @@ rec {
>        license = [ licenses.mit licenses.asl20 ];
>      };
>  
> -    buildInputs = [ bash ]
> +    nativeBuildInputs = [ autoPatchelfHook ];

This should be not included in the darwin build.
