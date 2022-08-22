From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Mon, 22 Aug 2022 23:39:29 +0000
Message-ID: <187934.rc952016404@nixpkgs.nixlore.dev>
In-Reply-To: <187934.patch.7b24b57c14b9@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.patch.7b24b57c14b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r952016404
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -43,12 +52,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ lua curl which ];
> +  buildInputs = [ curl which ];
>  
>    postInstall = ''
>      sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
> +
> +    substituteInPlace $out/etc/luarocks/* \
> +      --replace '${buildPackages.lua}' '${lua}'

not working

```
luarocks-aarch64-unknown-linux-gnu> substituteStream(): WARNING: pattern '/nix/store/5cgx22if7s7m3xj82l0nmsyq8r687ww6-lua-5.2.4' doesn't match anything in file '/nix/store/5mwl1bfhph35613pz4wl7m1s78l71a5s-luarocks-aarch64-unknown-linux-gnu-3.9.0/etc/luarocks/config-5.2.lua'
```

```
variables = {
   LUA_DIR = "/nix/store/agf0vdbw8p7v33nyq0pl27ysgs1xgm0f-lua-5.2.4";
   LUA_BINDIR = "/nix/store/agf0vdbw8p7v33nyq0pl27ysgs1xgm0f-lua-5.2.4/bin";
}
```
