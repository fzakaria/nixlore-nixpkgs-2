From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 20:10:27 +0000
Message-ID: <100402.rc551541715@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551541715
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -248,11 +248,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];

> But that case is solved by using nouveau or keeping nvidia updated.

Or not. This is very new GPU and nouveau doesn't seem to support it yet: https://nouveau.freedesktop.org/CodeNames.html

In each major release we will have those cases, a new GPU line being released that is not supported by anything other than vesa. I think we should keep continue to support those cases, for all the reasons I said above.

> See: https://www.phoronix.com/scan.php?page=news_item&px=XServer-Abandonware

Yeah, it is not being updated often. However it doesn't mean it will die tomorrow, next years or in the next 5-10 years. X11 will probably continue to live forever, because there is tons of old software and servers out there.
