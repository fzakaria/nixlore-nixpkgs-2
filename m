From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:23:52 +0000
Message-ID: <126894.rc651380332@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651380332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mp3gain/default.nix b/pkgs/applications/audio/mp3gain/default.nix
> @@ -1,9 +1,10 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "mp3gain-1.6.2";
> +stdenv.mkDerivation rec {
> +  pname = "mp3gain";
> +  version = "1.6.2";
>    src = fetchurl {
> -    url = "mirror://sourceforge/mp3gain/mp3gain-1_6_2-src.zip";
> +    url = "mirror://sourceforge/${pname}/${pname}-1_6_2-src.zip";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${lib.replaceStrings ["."] ["_"] version}-src.zip";
```
