From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bzip2, zstd: Add `enableStatic` option
Date: Tue, 13 Jun 2023 23:03:28 +0000
Message-ID: <237563.rc1228788830@nixpkgs.nixlore.dev>
In-Reply-To: <237563@nixpkgs.nixlore.dev>
References: <237563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237563#discussion_r1228788830
X-GitHub-Login: l0b0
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

Is the purpose of this *only* to avoid a rebuild? If so, isn't it more important to keep the code simple?
