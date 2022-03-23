From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 02:01:58 +0000
Message-ID: <164646.rc832772807@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r832772807
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -295,19 +326,88 @@ buildStdenv.mkDerivation ({
> [...]
> +  '';
> +
> +  postBuild = ''
> +    cd ..
> +  '';
>  
> +  makeFlags = extraMakeFlags;
> +  #separateDebugInfo = enableDebugSymbols;

Had to disable `separateDebugInfo` because it would fail to create the debug output at the very end of the build process and I would love if you could have a look. @oxalica
