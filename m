From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:03:31 +0000
Message-ID: <104662.rc528654633@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528654633
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vorbis-tools/default.nix b/pkgs/applications/audio/vorbis-tools/default.nix
> @@ -8,7 +8,9 @@ let
> [...]
>  in
>  stdenv.mkDerivation {
> -  name = "vorbis-tools-1.4.0";
> +  pname = "vorbis-tools";
> +  version = "1.4.0";
> +
>    src = fetchurl {
>      url = "http://downloads.xiph.org/releases/vorbis/vorbis-tools-1.4.0.tar.gz";

```suggestion
    url = "http://downloads.xiph.org/releases/vorbis/${pname}-${version}.tar.gz";
```
