From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:01:38 +0000
Message-ID: <104662.rc528653696@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528653696
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/paprefs/default.nix b/pkgs/applications/audio/paprefs/default.nix
> @@ -11,10 +11,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "paprefs-1.1";
> +  pname = "paprefs";
> +  version = "1.1";
>  
>    src = fetchurl {
> -    url = "https://freedesktop.org/software/pulseaudio/paprefs/${name}.tar.xz";
> +    url = "https://freedesktop.org/software/pulseaudio/paprefs/${pname}-${version}.tar.xz";

```suggestion
    url = "https://freedesktop.org/software/pulseaudio/${pname}/${pname}-${version}.tar.xz";
```
