From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 13:51:52 +0000
Message-ID: <122800.rc631825766@nixpkgs.nixlore.dev>
In-Reply-To: <122800.rc631796321@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev> <122800.rc631796321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#discussion_r631825766
X-GitHub-Login: stephank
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

This just seemed more concise and doesn't fail. I think an alternate dir would look like:

```nix
{
  dontUseCmakeBuildDir = true;
  preConfigure = ''
    mkdir _build
    cd _build
    cmakeDir=..
  '';
}
```

> Maybe you can ask upstream to make a release with those fixes?

I'm not familiar with these packages to know what that would do with ydotool.

> Anyway, I think we should rather mark it as broken.

Good point, I made a change for this.
