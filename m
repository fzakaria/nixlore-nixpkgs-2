From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 07 Oct 2021 18:38:24 +0000
Message-ID: <139948.rc724437881@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718816385@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718816385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r724437881
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
> @@ -19,6 +30,8 @@ stdenv.mkDerivation rec {
>      mv etc/jitsi/jibri/* $out/etc/jitsi/jibri/
>      mv opt/jitsi/jibri/* $out/opt/jitsi/jibri/
>  
> +    cat '${xorgModulePaths}' >> $out/etc/jitsi/jibri/xorg-video-dummy.conf

The contents of xorgModulePaths are currently appended to the bottom of an existing xorg-video-dummy.conf file that comes from upstream. The proposed version with cp would result in the existing contents of the file being overwritten.
