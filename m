From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Tue, 26 Apr 2022 11:19:47 +0000
Message-ID: <166428.rc858594559@nixpkgs.nixlore.dev>
In-Reply-To: <166428.rc858128565@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.rc858128565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r858594559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -71,21 +92,39 @@ stdenv.mkDerivation rec {
>  
>    src = srcs.${stdenv.hostPlatform.system};
>  
> -  dontUnpack = true;
> +  dontUnpack = if stdenv.isLinux then true else null;

> I wouldn't remove the `if`, because it helps readability,

Not sure why I removed that.
