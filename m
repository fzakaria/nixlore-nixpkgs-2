From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: Don't depend on systemd when doing libonly
Date: Sat, 15 Oct 2022 20:12:06 +0000
Message-ID: <195979.rc996349818@nixpkgs.nixlore.dev>
In-Reply-To: <195979.patch.8f652e28c460@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev> <195979.patch.8f652e28c460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979#discussion_r996349818
X-GitHub-Login: alyssais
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

If I understand this correctly, the check for cross-compiling was only there to avoid mass rebuilds.  Can we please drop it if so, since you're targeting staging anyway?
