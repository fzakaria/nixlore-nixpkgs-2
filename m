From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Fri, 01 Jan 2021 07:41:22 +0000
Message-ID: <108032.rc550742463@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550501341@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550501341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550742463
X-GitHub-Login: Mic92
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

> I would like to stick with making all those that we didn't define invalid store paths that never exist. This avoids weird situations where it sometimes works because LD_LIBRARY_PATH was set to something else (for whatever reason).

Setting LD_LIBRARY_PATH breaks all kinds of stuff not sure we need hardening against it. Afaik DT_RPATH as higher priority over `LD_LIBRARY_PATH`. So a valid path in the the rpath of the binary should have the same effect and can be only overridden by `LD_PRELOAD`. However patching source code seems less error prone to me compared to wrapping binaries since we don't know what source code ends up in some binaries.
