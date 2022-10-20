From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: Don't depend on systemd when doing libonly
Date: Thu, 20 Oct 2022 13:43:52 +0000
Message-ID: <195979.rc1000652589@nixpkgs.nixlore.dev>
In-Reply-To: <195979.rc996349818@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev> <195979.rc996349818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979#discussion_r1000652589
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -9,7 +9,7 @@
>  
>  , x11Support ? false
>  
> -, useSystemd ? stdenv.isLinux
> +, useSystemd ? (stdenv.isLinux && (!stdenv.hostPlatform == stdenv.buildPlatform || libOnly))

Absolutely, my bad @alyssais
