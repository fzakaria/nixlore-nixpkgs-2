From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bitwig Studio : 3.2.8 -> 3.3.1
Date: Sat, 26 Dec 2020 16:25:13 +0000
Message-ID: <107630.rc549008209@nixpkgs.nixlore.dev>
In-Reply-To: <107630.patch.0863300f1739@nixpkgs.nixlore.dev>
References: <107630@nixpkgs.nixlore.dev> <107630.patch.0863300f1739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107630#discussion_r549008209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,23 +1,74 @@
> [...]
> +    sha256 = "0f7xysk0cl48q7i28m25hasmrp30grgm3kah0s7xmkjgm33887pi";
>    };
>  
> -  buildInputs = oldAttrs.buildInputs ++ [ xorg.libXtst ];
> +  nativeBuildInputs = [ dpkg makeWrapper ];
>  
> -  runtimeDependencies = [ pulseaudio libjack2 ];
> +  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";

```suggestion
  unpackCmd = ''
    mkdir -p root
    dpkg-deb -x $curSrc root
  '';
```
