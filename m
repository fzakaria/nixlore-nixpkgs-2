From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: add zlib as runtime dependency
Date: Wed, 02 Sep 2020 17:57:11 +0000
Message-ID: <96855.rc482260460@nixpkgs.nixlore.dev>
In-Reply-To: <96855.rc482182574@nixpkgs.nixlore.dev>
References: <96855@nixpkgs.nixlore.dev> <96855.rc482182574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96855#discussion_r482260460
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -53,6 +53,8 @@ rustPlatform.buildRustPackage rec {
>      done
>      popd
>  
> +    wrapProgram $out/bin/rustup --prefix "LD_LIBRARY_PATH" : "${libPath}"

ah, I see, it calls another executable. The current wrapping is fine then :)
