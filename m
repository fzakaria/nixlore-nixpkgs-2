From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 14:55:55 +0000
Message-ID: <142850.rc735686221@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735603437@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735603437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735686221
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  unpackPhase = ''
> +    cat $src | gzip -d > scala-cli
> +  '';
> +
> +  nativeBuildInputs = [
> +    zlib
> +    stdenv.cc.cc

In autopatchelf :) definitely in the Linux version, not sure about Mac (it works for me without any patching, but maybe it's because I already have these libraries in the system)

Skipping these two gives this result on Linux:

```
  libstdc++.so.6 -> not found!
  libz.so.1 -> not found!
autoPatchelfHook could not satisfy dependency libstdc++.so.6 wanted by /nix/store/8s21g0ppr4kzg32s8a4va1vsn0f7av9b-scala-cli-0.0.7/bin/scala-cli
autoPatchelfHook could not satisfy dependency libz.so.1 wanted by /nix/store/8s21g0ppr4kzg32s8a4va1vsn0f7av9b-scala-cli-0.0.7/bin/scala-cli
```
