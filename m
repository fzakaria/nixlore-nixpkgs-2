From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Fri, 02 Jul 2021 11:56:09 +0000
Message-ID: <128889.rc662958097@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r662958097
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    repo = "mold";
> +    rev = "v${version}";
> +    sha256 = "sha256-yIkW6OCXhlHZ1jC8/yMAdJbSgY9K40POT2zWv6wYr5E=";
> +  };
> +  nativeBuildInputs = [ clang_12 cmake lld_12 tbb xxHash zlib openssl git ];
> +  dontUseCmakeConfigure = true;
> +  buildPhase = "make -j $NIX_BUILD_CORES";
> +  installPhase = "mkdir -p $out $out/bin $out/share/man/man1 && PREFIX=$out make install";

This could be replaced with makeFlags : 
```nix
{
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
}
```
You should also probably add a symbolic link of $out/lib/mold/mold-wrapper.so to $out/bin because of that : https://github.com/rui314/mold/blob/9a09c777d9460ebe7eb498d1cc0327915f8bbcdc/subprocess.cc#L271, a postInstall hook should do the trick
```nix
{
  postInstall = ''
    ln -s "$out/lib/mold/mold-wrapper.so" "$out/bin/mold-wrapper.so";
  '';
}
```
