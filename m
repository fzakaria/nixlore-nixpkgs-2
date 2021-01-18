From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Mon, 18 Jan 2021 22:48:43 +0000
Message-ID: <109722.rc559825130@nixpkgs.nixlore.dev>
In-Reply-To: <109722.rc559451357@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev> <109722.rc559451357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#discussion_r559825130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -16,6 +16,19 @@ with stdenv.lib;
> [...]
> +  ebtables-compat = stdenv.mkDerivation {
> +    pname = "ebtables-compat";
> +    version = ebtables.version;
> +    src = null;
> +    buildInputs = [ ebtables ];
> +    buildCommand = ''
> +      mkdir -p $out/bin
> +      ln -sf ${ebtables}/bin/ebtables-legacy $out/bin/ebtables

If we might break other packages we shouldn't rename it for all of them.
If you don't want to redo the buildsystem than I think your current approach is totally fine.
