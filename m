From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg2: add "dev" and "man" outputs
Date: Wed, 21 Sep 2022 01:26:59 +0000
Message-ID: <191778.rc975953601@nixpkgs.nixlore.dev>
In-Reply-To: <191778.patch.7fe991a9b022@nixpkgs.nixlore.dev>
References: <191778@nixpkgs.nixlore.dev> <191778.patch.7fe991a9b022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191778#discussion_r975953601
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smpeg2/default.nix b/pkgs/development/libraries/smpeg2/default.nix
> @@ -24,12 +24,16 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      sh autogen.sh
>    '';
>  
>    postInstall = ''
> -    wrapProgram $out/bin/smpeg2-config \
> +    mkdir -p $dev/bin
> +    mv $out/bin/smpeg2-config $dev/bin/smpeg2-config

Those two lines (mkdir+mv) can be replaced with:

```
moveToOutput bin/smpeg2-config "$dev"
```
