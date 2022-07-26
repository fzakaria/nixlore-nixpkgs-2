From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Tue, 26 Jul 2022 10:54:13 +0000
Message-ID: <181512.rc929819128@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r929819128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -8,9 +8,16 @@ https://dotnet.microsoft.com/download/dotnet
> [...]
> +    buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
> +    buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
> +  };
> +
> +  ## Files in versions/ are generated automatically by print-hashes.sh ##
> +  dotnet_3_1 = (import ./versions/3.1.nix (buildAttrs // { icu = icu70; }));
> +  dotnet_5_0 = (import ./versions/5.0.nix (buildAttrs // { inherit icu; }));
> +  dotnet_6_0 = (import ./versions/6.0.nix (buildAttrs // { inherit icu; }));

```suggestion
  dotnet_3_1 = import ./versions/3.1.nix (buildAttrs // { icu = icu70; });
  dotnet_5_0 = import ./versions/5.0.nix (buildAttrs // { inherit icu; });
  dotnet_6_0 = import ./versions/6.0.nix (buildAttrs // { inherit icu; });
```
