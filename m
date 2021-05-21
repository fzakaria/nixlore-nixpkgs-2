From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Fri, 21 May 2021 22:40:15 +0000
Message-ID: <123936.rc637274371@nixpkgs.nixlore.dev>
In-Reply-To: <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev> <123936.patch.05aa68850cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#discussion_r637274371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -37,6 +39,8 @@ stdenv.mkDerivation rec {
>    mesonFlags = [
>      # There's a dependency cycle with umockdev and the tests fail to LD_PRELOAD anyway
>      "-Dtests=disabled"
> +    "-Dintrospection=${if withIntrospection then "enabled" else "disabled"}"
> +    "-Dvapi=${if withVala then "enabled" else "disabled"}"

Maybe I would not even bother with the rest and just do

```suggestion
  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
    "-Dintrospection=disabled"
    "-Dvapi=disabled"
```
