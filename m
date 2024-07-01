From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Mon, 01 Jul 2024 21:46:23 +0000
Message-ID: <242920.rc1661572226@nixpkgs.nixlore.dev>
In-Reply-To: <242920.rc1260300596@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev> <242920.rc1260300596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#discussion_r1661572226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      autoreconfHook
> +  ] ++ lib.optionals cryptoSupport [
> +    libgcrypt

This might work for an alternative: https://github.com/NixOS/nixpkgs/blob/6b251b07d2800831cf84924b69939aeeb11de763/pkgs/by-name/li/libgnome-keyring/package.nix#L20-L24
