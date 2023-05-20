From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento4: fix on darwin, remove broken on aarch64
Date: Sat, 20 May 2023 18:29:52 +0000
Message-ID: <233033.rc1199644743@nixpkgs.nixlore.dev>
In-Reply-To: <233033.patch.6b8d30fc5036@nixpkgs.nixlore.dev>
References: <233033@nixpkgs.nixlore.dev> <233033.patch.6b8d30fc5036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233033#discussion_r1199644743
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/bento4/default.nix b/pkgs/tools/video/bento4/default.nix
> @@ -23,17 +23,21 @@ stdenv.mkDerivation rec {
> [...]
> -    find -iname '*.so' -exec mv --target-directory="$out/lib" {} \;
> +    find -iname '*${stdenv.hostPlatform.extensions.sharedLibrary}' -exec mv --target-directory="$out/lib" {} \;
>      find -maxdepth 1 -executable -type f -exec mv --target-directory="$out/bin" {} \;
>      runHook postInstall
>    '';
>  
> +  # Patch binaries to use our dylib
> +  fixupPhase = lib.optional stdenv.isDarwin ''

```suggestion
  postInstall = lib.optionalString stdenv.isDarwin ''
```

Or `preFixup`. We certainly don't want to cancel `fixupPhase` on Linux.
