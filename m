From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.2 -> 0.1.3
Date: Thu, 07 Apr 2022 18:30:58 +0000
Message-ID: <167689.rc845451452@nixpkgs.nixlore.dev>
In-Reply-To: <167689.patch.eed1123ed1d1@nixpkgs.nixlore.dev>
References: <167689@nixpkgs.nixlore.dev> <167689.patch.eed1123ed1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167689#discussion_r845451452
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -42,9 +43,9 @@ stdenv.mkDerivation {
>    # We need to call autopatchelf before generating completions
>    dontAutoPatchelf = true;
>  
> -  postFixup = ''
> +   postFixup = lib.optionalString stdenv.isLinux ''

isn't indentation off here?
