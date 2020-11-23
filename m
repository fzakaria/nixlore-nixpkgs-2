From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:10:25 +0000
Message-ID: <104662.rc528658223@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528658223
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fswebcam/default.nix b/pkgs/os-specific/linux/fswebcam/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "fswebcam-20200725";
> +  pname = "fswebcam";
> +  version = "20200725";
>  
>    src = fetchurl {
> -    url = "https://www.sanslogic.co.uk/fswebcam/files/${name}.tar.gz";
> +    url = "https://www.sanslogic.co.uk/fswebcam/files/${pname}-${version}.tar.gz";

```suggestion
    url = "https://www.sanslogic.co.uk/${pname}/files/${pname}-${version}.tar.gz";
```
