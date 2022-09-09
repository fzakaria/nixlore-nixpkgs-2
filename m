From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: several usability improvements
Date: Fri, 09 Sep 2022 09:54:23 +0000
Message-ID: <190403.rc966863859@nixpkgs.nixlore.dev>
In-Reply-To: <190403.patch.4a8eb528bee9@nixpkgs.nixlore.dev>
References: <190403@nixpkgs.nixlore.dev> <190403.patch.4a8eb528bee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190403#discussion_r966863859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -134,45 +150,87 @@ in stdenvNoCC.mkDerivation (args // {
> [...]
> +
> +        # Derivations may set flags such as `--runtime <rid>` based on the host platform to avoid restoring/building nuget dependencies they dont have or dont need.
> +        # This introduces an issue; In this script we loop over all platforms from `meta` and add the RID flag for it, as to fetch all required dependencies.
> +        # The script would inherit the RID flag from the derivation based on the platform building the script, and set the flag for any iteration we do over the RIDs.
> +        # That causes conflicts. To circumvent it we remove all occurances of the flag.
> +        flags =
> +          let
> +            hasRid = flag: builtins.any (v: v) (map (rid: lib.hasInfix rid flag) (lib.attrValues dotnet-sdk.runtimeIdentifierMap));

```suggestion
            hasRid = flag: lib.any (v: v) (map (rid: lib.hasInfix rid flag) (lib.attrValues dotnet-sdk.runtimeIdentifierMap));
```

https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L215
