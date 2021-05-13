From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 18:10:02 +0000
Message-ID: <122800.rc632004268@nixpkgs.nixlore.dev>
In-Reply-To: <122800.rc631796321@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev> <122800.rc631796321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#discussion_r632004268
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -17,11 +17,14 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Conflict on case-insensitive filesystems.
> +  dontUseCmakeBuildDir = true;

```
{
  dontUseCmakeBuildDir = true;
  preConfigure = ''
    mkdir _build
    cd _build
    cmakeDir=..
  '';
}
```
That's essentially what the cmake hook does anyway. I think `dontUseCmakeBuildDir = true;` is fine. Shouldn't affect installation.... dependning on upstream's logic.
