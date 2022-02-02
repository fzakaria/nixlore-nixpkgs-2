From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Wed, 02 Feb 2022 11:40:29 +0000
Message-ID: <156565.rc797520310@nixpkgs.nixlore.dev>
In-Reply-To: <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r797520310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +  libsecp256k1_name =
> +    if stdenv.isLinux then "libsecp256k1.so.0"
> +    else if stdenv.isDarwin then "libsecp256k1.0.dylib"
> +    else "libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  libzbar_name =
> +    if stdenv.isLinux then "libzbar.so.0"

Shouldn't there be a symlink to `libzbar.so`?  If not why not create it instead of hacking here?
