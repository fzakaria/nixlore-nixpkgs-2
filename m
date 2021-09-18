From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.10.0 -> 0.13.1
Date: Sat, 18 Sep 2021 03:06:37 +0000
Message-ID: <137972.rc711431252@nixpkgs.nixlore.dev>
In-Reply-To: <137972.rc711418660@nixpkgs.nixlore.dev>
References: <137972@nixpkgs.nixlore.dev> <137972.rc711418660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137972#discussion_r711431252
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -3,21 +3,25 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = if stdenv.isDarwin
>      then [ libiconv CoreServices Security ]
>      else [ openssl ];
>  
> -  cargoSha256 = "sha256-0ehz0ETNA2gOvTJUu8uq5H+bv4VXOJMq6AA8kn65m/Q=";
> +  patches = [

this worked for me
```rust
  checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
```
