From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stretchly: 1.7.0 -> 1.8.1
Date: Thu, 25 Nov 2021 16:20:58 +0000
Message-ID: <147374.rc757020776@nixpkgs.nixlore.dev>
In-Reply-To: <147374.patch.edc83a9bf054@nixpkgs.nixlore.dev>
References: <147374@nixpkgs.nixlore.dev> <147374.patch.edc83a9bf054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147374#discussion_r757020776
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      mkdir -p $out/bin $out/share/${pname}/
> -    mv resources/app.asar $out/share/${pname}/
> +    mv resources/app.asar* $out/share/${pname}/

The new version contains `resources/app.asar.unpacked/node_modules` which also need to be copied. Or `electron` will raise an error about file not found.
