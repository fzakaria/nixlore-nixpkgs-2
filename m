From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Fri, 07 Oct 2022 10:48:40 +0000
Message-ID: <194276.rc989955067@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc986152844@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc986152844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r989955067
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -163,11 +158,10 @@ stdenvNoCC.mkDerivation (args // {
>          # That causes conflicts. To circumvent it we remove all occurances of the flag.
>          flags =
>            let
> -            hasRid = flag: lib.any (v: v) (map (rid: lib.hasInfix rid flag) (lib.attrValues dotnet-sdk.runtimeIdentifierMap));
> +            isRuntime = flag: lib.hasPrefix "--runtime" flag;

Without thinking about it, I wrote a derivation that used `[ "--runtime" "linux-x64" ]` (which IMO is more natural than a single string), and it worked fine except for fetch-deps.  That doesn't work with either the new or old method here...

There must be a less fragile way of doing this. :thinking:
