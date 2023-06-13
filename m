From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bzip2, zstd: Add `enableStatic` option
Date: Tue, 13 Jun 2023 23:14:49 +0000
Message-ID: <237563.rc1228794544@nixpkgs.nixlore.dev>
In-Reply-To: <237563.rc1228788830@nixpkgs.nixlore.dev>
References: <237563@nixpkgs.nixlore.dev> <237563.rc1228788830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237563#discussion_r1228794544
X-GitHub-Login: nh2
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

> Is the purpose of this _only_ to avoid a rebuild?

Yes, the usage of `else null` is.

With a rebuild, the entirety of nixpkgs would be rebuilt, so ofborg could not build it, this commit could not be cherry-picked easily, and it would have to target `staging`.

I am thinking that a followup PR to `staging` that removes `else null` could do the code simplification. But happy to hear others' opinions!
