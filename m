From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: init at 0.2.0
Date: Thu, 13 Apr 2023 13:14:41 +0000
Message-ID: <219005.rc1165505033@nixpkgs.nixlore.dev>
In-Reply-To: <219005.rc1125457852@nixpkgs.nixlore.dev>
References: <219005@nixpkgs.nixlore.dev> <219005.rc1125457852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219005#discussion_r1165505033
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  extraPkgs = pkgs: [

Getting following error when trying to remove this
```
error: attempt to call something which is not a function but a list

       at /home/onny/projects/nixpkgs/pkgs/build-support/appimage/default.nix:51:49:

           50|       targetPkgs = pkgs: [ appimage-exec ]
           51|         ++ defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs pkgs;
             |                                                 ^
           52|
(use '--show-trace' to show detailed location information)
```
