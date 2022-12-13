From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Tue, 13 Dec 2022 07:16:20 +0000
Message-ID: <205809.rc1046735086@nixpkgs.nixlore.dev>
In-Reply-To: <205809.rc1046472043@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev> <205809.rc1046472043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#discussion_r1046735086
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -117,7 +117,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>  
>    nativeBuildInputs = nativeBuildInputs ++ [
>      cacert

Good point, cacert shouldn't even have any "native" parts and would at most be in `buildInputs`. 

This has more potential for breakage though as I can imagine some builds might have depended on cacert before (without declaring it).  
If a build depends on something it doesn't declare, that's a bug though and it should be fixed by its maintainers. I think we can apply the pull principle here.
