From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bzip2, zstd: Add `enableStatic` option
Date: Wed, 14 Jun 2023 12:57:31 +0000
Message-ID: <237563.rc1229579035@nixpkgs.nixlore.dev>
In-Reply-To: <237563.rc1228788830@nixpkgs.nixlore.dev>
References: <237563@nixpkgs.nixlore.dev> <237563.rc1228788830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237563#discussion_r1229579035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -48,7 +49,10 @@ in {
>    outputs = [ "bin" "dev" "out" "man" ];
>  
>    configureFlags =
> -    lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
> +    lib.optional enableStatic "--enable-static" ++
> +    lib.optional disableShared "--disable-shared";
> +
> +  dontDisableStatic = if enableStatic then true else null; # null to not cause rebuild vs historic versions that didn't have the attribute at all

we have no urgency here so please target staging straight away and avoid the rebuild reducing tricks
