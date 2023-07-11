From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Tue, 11 Jul 2023 21:27:12 +0000
Message-ID: <242920.rc1260300596@nixpkgs.nixlore.dev>
In-Reply-To: <242920.patch.b68733f8933d@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev> <242920.patch.b68733f8933d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#discussion_r1260300596
X-GitHub-Login: SuperSandro2000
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

We should add a short comment why this is added here
