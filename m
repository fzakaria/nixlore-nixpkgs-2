From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: add zlib as runtime dependency
Date: Wed, 02 Sep 2020 15:56:03 +0000
Message-ID: <96855.rc482182574@nixpkgs.nixlore.dev>
In-Reply-To: <96855.patch.cea637dc69ee@nixpkgs.nixlore.dev>
References: <96855@nixpkgs.nixlore.dev> <96855.patch.cea637dc69ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96855#discussion_r482182574
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -53,6 +53,8 @@ rustPlatform.buildRustPackage rec {
>      done
>      popd
>  
> +    wrapProgram $out/bin/rustup --prefix "LD_LIBRARY_PATH" : "${libPath}"

since rustup is an elf, i would prefer to patchelf it instead:
```suggestion
    rpath=$(patchelf --print-rpath $out/bin/rustup)
    patchelf --set-rpath "$rpath:${libPath}" $out/bin/rustup
```
