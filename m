From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Tue, 12 Apr 2022 12:12:51 +0000
Message-ID: <161162.rc848363500@nixpkgs.nixlore.dev>
In-Reply-To: <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev> <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r848363500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -84,15 +84,17 @@ let
>      # TODO: make this unconditional
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "address-model=${toString stdenv.hostPlatform.parsed.cpu.bits}"
> -    "architecture=${toString stdenv.hostPlatform.parsed.cpu.family}"
> +    "architecture=${if stdenv.hostPlatform.isMips64 then "mips64" else toString stdenv.hostPlatform.parsed.cpu.family}"
> +  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

```suggestion
```
That is duplicated with line 85, isn't it?
