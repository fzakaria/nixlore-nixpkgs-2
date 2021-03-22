From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Mon, 22 Mar 2021 14:03:46 +0000
Message-ID: <114821.rc598743310@nixpkgs.nixlore.dev>
In-Reply-To: <114821.rc598497551@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.rc598497551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r598743310
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -27,11 +27,13 @@ stdenv.mkDerivation rec {
>      readelf -d $out/bin/catatonit | grep 'There is no dynamic section in this file.'
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) podman; };

That's fine I think. We can always add more tests to explicitly test `catatonit`. In the mean time it's good if ofborg knows to run podman tests whenever catatonit is bumped.
