From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: set c compiler to cc, fixes build on osx
Date: Thu, 02 Jul 2020 19:14:45 +0000
Message-ID: <91978.rc449219279@nixpkgs.nixlore.dev>
In-Reply-To: <91978.patch.083772d7eeb0@nixpkgs.nixlore.dev>
References: <91978@nixpkgs.nixlore.dev> <91978.patch.083772d7eeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91978#discussion_r449219279
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
> @@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
>    pname = "purple-matrix-unstable";
>    version = "2019-06-06";
>  
> +  buildFlags = "CC=cc";

```suggestion
  buildFlags = [ "CC=cc" ];
```
It does not matter right now but it well when structuredAttrs land.
