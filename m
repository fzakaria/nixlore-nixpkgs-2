From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Wed, 29 Sep 2021 19:21:45 +0000
Message-ID: <139948.rc718816385@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.04d1298d8371@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.04d1298d8371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r718816385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
> @@ -19,6 +30,8 @@ stdenv.mkDerivation rec {
>      mv etc/jitsi/jibri/* $out/etc/jitsi/jibri/
>      mv opt/jitsi/jibri/* $out/opt/jitsi/jibri/
>  
> +    cat '${xorgModulePaths}' >> $out/etc/jitsi/jibri/xorg-video-dummy.conf

```suggestion
    cp ${xorgModulePaths} $out/etc/jitsi/jibri/xorg-video-dummy.conf
```
