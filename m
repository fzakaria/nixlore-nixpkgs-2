From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Fri, 06 Aug 2021 10:58:34 +0000
Message-ID: <130561.rc684146135@nixpkgs.nixlore.dev>
In-Reply-To: <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r684146135
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -33,11 +46,17 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
>  
>    buildInputs = [
>      openssl
>      sqlite
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    CoreFoundation
> +    libiconv

I would prefer libiconv after Security, as security is a framework.
