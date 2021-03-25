From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: fixup dependencies
Date: Thu, 25 Mar 2021 19:01:44 +0000
Message-ID: <117599.rc601765691@nixpkgs.nixlore.dev>
In-Reply-To: <117599.patch.aab419f21911@nixpkgs.nixlore.dev>
References: <117599@nixpkgs.nixlore.dev> <117599.patch.aab419f21911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117599#discussion_r601765691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -61,10 +61,10 @@ stdenv.mkDerivation rec {
>    # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
>    # as the host-bzip2 will be in the path.
>    nativeBuildInputs = [ m4 bison flex gettext bzip2 ]
> -    ++ lib.optional stdenv.hostPlatform.isMusl [ pkg-config autoreconfHook ]
> -    ++ lib.optional enableDebuginfod [ pkg-config ];
> +    ++ lib.optionals stdenv.hostPlatform.isMusl [ pkg-config autoreconfHook ]
> +    ++ lib.optional (enableDebuginfod && !stdenv.hostPlatform.isMusl) pkg-config;

```suggestion
    ++ lib.optionals (enableDebuginfod || stdenv.hostPlatform.isMusl) [ pkg-config ];
```
