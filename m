From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: fix missing JDK in PATH
Date: Mon, 21 Mar 2022 10:04:56 +0000
Message-ID: <164568.rc830930118@nixpkgs.nixlore.dev>
In-Reply-To: <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
References: <164568@nixpkgs.nixlore.dev> <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164568#discussion_r830930118
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -18,13 +18,18 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ unzip gradle ];
> -  buildInputs = [ openjdk11 gradle ];
> +  buildInputs = [ openjdk11 gradle makeWrapper ];

Please add `makeWrapper` to `nativeBuildInputs`.
