From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: fix cross-compilation
Date: Tue, 06 Oct 2020 03:35:31 +0000
Message-ID: <99583.rc499987392@nixpkgs.nixlore.dev>
In-Reply-To: <99583.patch.cba24b487e3b@nixpkgs.nixlore.dev>
References: <99583@nixpkgs.nixlore.dev> <99583.patch.cba24b487e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99583#discussion_r499987392
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
> [...]
>     ++ stdenv.lib.optional sensord rrdtool;
>  
> -  makeFlags = [ "PREFIX=${placeholder "out"}" "ETCDIR=${placeholder "out"}/etc" ]
> -    ++ stdenv.lib.optional sensord "PROG_EXTRA=sensord";
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "ETCDIR=${placeholder "out"}/etc"
> +    "CC=${stdenv.cc.targetPrefix}gcc"

```suggestion
    "CC=${stdenv.cc.targetPrefix}cc"
```
or it won't work with clang
