From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: 1.9 -> 1.10
Date: Thu, 05 Nov 2020 18:29:11 +0000
Message-ID: <102926.rc518271845@nixpkgs.nixlore.dev>
In-Reply-To: <102926.patch.35632a4b96c5@nixpkgs.nixlore.dev>
References: <102926@nixpkgs.nixlore.dev> <102926.patch.35632a4b96c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102926#discussion_r518271845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pugixml/default.nix b/pkgs/development/libraries/pugixml/default.nix
> @@ -1,34 +1,41 @@
> [...]
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if shared then "ON" else "OFF"}" ];
> +  # Hack to be able to run the test, broken because we use
> +  # CMAKE_SKIP_BUILD_RPATH to avoid cmake resetting rpath on install
> +  preBuild = if stdenv.isDarwin then ''
> +    export DYLD_LIBRARY_PATH="`pwd`''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
> +  '' else ''
> +    export LD_LIBRARY_PATH="`pwd`''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

```suggestion
    export DYLD_LIBRARY_PATH="$(pwd)''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
  '' else ''
    export LD_LIBRARY_PATH="$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
```
