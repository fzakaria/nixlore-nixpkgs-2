From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] via: don't make hidraw devices world accessible
Date: Mon, 13 Mar 2023 09:20:09 +0000
Message-ID: <220009.rc1133639159@nixpkgs.nixlore.dev>
In-Reply-To: <220009.patch.16816b50c74c@nixpkgs.nixlore.dev>
References: <220009@nixpkgs.nixlore.dev> <220009.patch.16816b50c74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220009#discussion_r1133639159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/via/default.nix b/pkgs/tools/misc/via/default.nix
> @@ -28,7 +28,7 @@ appimageTools.wrapType2 {
>      cp -r ${appimageContents}/usr/share/icons $out/share
>  
>      mkdir -p $out/etc/udev/rules.d
> -    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
> +    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules

I read somewhere that TAG+="uaccess" is processed in some 70-....rules file, which means adding more uaccess rules in 92-viaa.rules won't work. (Why is the udev rule named "viaa" and not "via"?)
