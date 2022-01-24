From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 24 Jan 2022 16:01:49 +0000
Message-ID: <119942.rc790890065@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r790890065
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,16 +1,17 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "hello";
>    version = "2.10";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/hello/${pname}-${version}.tar.gz";
> +    url = "mirror://gnu/hello/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "mirror://gnu/hello/${finalAttrs.public.name}.tar.gz";
```
