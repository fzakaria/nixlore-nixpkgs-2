From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:00:31 +0000
Message-ID: <104662.rc528653115@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528653115
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mp3gain/default.nix b/pkgs/applications/audio/mp3gain/default.nix
> @@ -1,9 +1,11 @@
> [...]
> -  name = "mp3gain-1.6.2";
> +stdenv.mkDerivation rec{
> +  pname = "mp3gain";
> +  version = "1.6.2";
> +
>    src = fetchurl {
> -    url = "mirror://sourceforge/mp3gain/mp3gain-1_6_2-src.zip";
> +    url = "mirror://sourceforge/mp3gain/${pname}-${builtins.replaceStrings ["."] ["_"] version}-src.zip";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${builtins.replaceStrings ["."] ["_"] version}-src.zip";
```
