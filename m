From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Mon, 07 Mar 2022 15:50:44 +0000
Message-ID: <161052.rc820840568@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r820840568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,77 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "Use your tablet as graphic tablet/touch screen on your computer";
>      homepage = "https://github.com/H-M-H/Weylus";
>      license = with licenses; [ agpl3Only ];
>      maintainers = with maintainers; [ lom ];
> -    platforms = [ "x86_64-linux" ];

It currently is not building on darwin because libva -> libdrm -> libpciaccess which does not build on darwin. I don't think we should fix this blind. Not sure if you want to keep it like it is or change something.
