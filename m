From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: 1.9.2 -> 1.9.4
Date: Sun, 01 Nov 2020 19:28:17 +0000
Message-ID: <102379.rc515661526@nixpkgs.nixlore.dev>
In-Reply-To: <102379.patch.f35210908699@nixpkgs.nixlore.dev>
References: <102379@nixpkgs.nixlore.dev> <102379.patch.f35210908699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102379#discussion_r515661526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -23,27 +23,13 @@ stdenv.mkDerivation rec {
>    # Hack to be able to run the test, broken because we use
>    # CMAKE_SKIP_BUILD_RPATH to avoid cmake resetting rpath on install
>    preBuild = if stdenv.isDarwin then ''
> -    export DYLD_LIBRARY_PATH="`pwd`/src/lib_json''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
> +    export DYLD_LIBRARY_PATH="`pwd`/lib''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
>    '' else ''
> -    export LD_LIBRARY_PATH="`pwd`/src/lib_json''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
> +    export LD_LIBRARY_PATH="`pwd`/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

```suggestion
    export LD_LIBRARY_PATH="$(pwd)/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
```
