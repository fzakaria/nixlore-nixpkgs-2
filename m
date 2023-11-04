From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sat, 04 Nov 2023 14:27:24 +0000
Message-ID: <244426.rc1382405249@nixpkgs.nixlore.dev>
In-Reply-To: <244426.rc1382390338@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.rc1382390338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1382405249
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,30 @@ stdenv.mkDerivation rec {
>    cmakeBuildType = "RelWithDebInfo";
>    dontStrip = true;
>  
> +  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
> +    # Needed because of dlopen module loading code

We could prolly patch the package prefix into [the module loading code](https://github.com/OpenXRay/xray-16/blob/d9e484c7ebcb35321ad3a59b999b86b83628a0db/src/xrCore/ModuleLookup.cpp#L25-L63) but that seems needlessly limiting to me, and it's more effort than just making sure we don't trample over [upstream's rpath-setting code](https://github.com/OpenXRay/xray-16/blob/d9e484c7ebcb35321ad3a59b999b86b83628a0db/CMakeLists.txt#L39C1-L45) by not stripping away what they're setting.
