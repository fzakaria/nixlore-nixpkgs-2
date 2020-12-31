From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Thu, 31 Dec 2020 15:35:33 +0000
Message-ID: <108032.rc550506224@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550501341@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550501341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550506224
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
>        --replace \
>        "find_program('objcopy'" \
>        "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +  '' + (let
> +
> +    # To get a list of dynamically loaded libraries issue something like
> +    # `grep -ri 'dlopen("lib' $src` and update the below list.
> +    dlopenLibs = [

How about instead of having an explicit list that someone keeps manually up to date; we loop over everything in `buildInputs` implicitly?

Something like:
```bash
for input in $buildInputs; do
  for lib in $input/lib/*.so; do
    name=$(basename $lib)
    for file in $(grep -lr "dlopen(\"$name\")"); do
      substituteInPlace "$file" --replace "dlopen(\"$name\")" "dlopen(\"$lib\")"
    done
  done
done
```
