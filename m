From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 16:07:51 +0000
Message-ID: <103309.rc520682333@nixpkgs.nixlore.dev>
In-Reply-To: <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520682333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -66,45 +66,46 @@ in stdenv.mkDerivation rec {
> [...]
> +    "-Dstorage_disk=enabled"
> +    (opt "storage_rbd" enableCeph)
>    ] ++ optionals stdenv.isDarwin [
> -    "--with-init-script=none"
> +    "-Dinit_script=none"
>    ];
>  
>    installFlags = [

`installFlags` will not do anything – ninja does not allow install time configuration.
