From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 16:19:33 +0000
Message-ID: <221518.rc1141404769@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141404769
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -121,11 +121,15 @@ let
> [...]
> -    name = "dotnet-sdk-${dotnet-sdk.version}-source";
> -    deps = [ sdkDeps ];
> +  sdkDeps = lib.lists.flatten [ dotnet-sdk.packages ];
> +
> +  sdkSource = let
> +    version = if dotnet-sdk ? version
> +              then dotnet-sdk.version
> +              else lib.concatStringsSep "-" dotnet-sdk.passthru.versions;

```suggestion
    version = dotnet-sdk.version or (lib.concatStringsSep "-" dotnet-sdk.versions);
```
Ideally `(combinePackages [ ... ]).version` should already contain the correct value so we don't have to compute it here.
