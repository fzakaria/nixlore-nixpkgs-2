From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Mon, 22 Mar 2021 08:11:35 +0000
Message-ID: <114821.rc598497551@nixpkgs.nixlore.dev>
In-Reply-To: <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r598497551
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -27,11 +27,13 @@ stdenv.mkDerivation rec {
>      readelf -d $out/bin/catatonit | grep 'There is no dynamic section in this file.'
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) podman; };

Not sure about this. The tests are for `podman`, not `catatonit`. If `podman` tests fail, that does not mean `catatonit` is broken.
