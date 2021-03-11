From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Thu, 11 Mar 2021 07:18:38 +0000
Message-ID: <92782.rc592117026@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc587001376@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc587001376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r592117026
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,38 @@
> [...]
> +  makeFlags = [
> +    "-Clib"
> +  ];
> +
> +  postInstall = ''
> +    ln $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
> +    ln $out/include/mosquitto.h $out/lib/mosquitto.h
> +  '';

Sorry for keeping you waiting, I must have missed the notifications for your comments. Honestly, I think it should be fine not having the meta section, especially since I would like to remove this package from Nixpkgs as soon as [ACLK-NG](https://github.com/NixOS/nixpkgs/pull/92782#discussion_r583834062) is present in the Netdata package provided by Nixpkgs. If you think a meta section is necessary, I will of course add it.
