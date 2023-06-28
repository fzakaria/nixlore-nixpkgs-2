From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: 4.1.2 -> 4.2.0
Date: Wed, 28 Jun 2023 05:43:17 +0000
Message-ID: <226427.rc1244711324@nixpkgs.nixlore.dev>
In-Reply-To: <226427.rc1243885861@nixpkgs.nixlore.dev>
References: <226427@nixpkgs.nixlore.dev> <226427.rc1243885861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226427#discussion_r1244711324
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
> @@ -37,11 +38,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    postInstall = ''
>      wrapProgram $out/bin/wluma \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
>    '';
>  
>    meta = with lib; {

Thanks for your review! I added the changelog URL, removed `stdenv` and `llvmPackages`, and rebased the commit to the latest master branch.
