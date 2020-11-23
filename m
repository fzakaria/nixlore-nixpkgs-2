From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:01:50 +0000
Message-ID: <104662.rc528653796@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528653796
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianobar/default.nix b/pkgs/applications/audio/pianobar/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "pianobar-2020.04.05";
> +  pname = "pianobar";
> +  version = "2020.04.05";
>  
>    src = fetchurl {
> -    url = "http://6xq.net/projects/pianobar/${name}.tar.bz2";
> +    url = "http://6xq.net/projects/pianobar/${pname}-${version}.tar.bz2";

```suggestion
    url = "http://6xq.net/projects/${pname}/${pname}-${version}.tar.bz2";
```
