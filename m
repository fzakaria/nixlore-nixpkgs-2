From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotspot: Fix Rust demangling support
Date: Sat, 11 Mar 2023 10:51:05 +0000
Message-ID: <220488.rc1133068023@nixpkgs.nixlore.dev>
In-Reply-To: <220488.patch.80cd61dd415c@nixpkgs.nixlore.dev>
References: <220488@nixpkgs.nixlore.dev> <220488.patch.80cd61dd415c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220488#discussion_r1133068023
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -62,6 +62,10 @@ mkDerivation rec {
>      mkdir -p 3rdparty/{perfparser,PrefixTickLabels}/.git
>    '';
>  
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${rustc-demangle}/lib"

Please use `lib.makeLibraryPath`
