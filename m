From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:00:20 +0000
Message-ID: <104662.rc528653006@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528653006
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
> @@ -10,9 +10,11 @@ let
> [...]
>    libshout241 = libshout.overrideAttrs (o: rec {
> -    name = "libshout-2.4.1";
> +    pname = "libshout";
> +    version = "2.4.1";
> +
>      src = fetchurl {
> -      url = "http://downloads.xiph.org/releases/libshout/${name}.tar.gz";
> +      url = "http://downloads.xiph.org/releases/libshout/${pname}-${version}.tar.gz";

```suggestion
      url = "http://downloads.xiph.org/releases/${pname}/${pname}-${version}.tar.gz";
```
