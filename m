From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: Don't depend on systemd when doing libonly
Date: Sat, 15 Oct 2022 15:52:20 +0000
Message-ID: <195979.rc996322726@nixpkgs.nixlore.dev>
In-Reply-To: <195979.patch.8f652e28c460@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev> <195979.patch.8f652e28c460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979#discussion_r996322726
X-GitHub-Login: risicle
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

I think this expression would be clearer if the `!` were outside the bracket (assuming that will have the same meaning - evidently this is not clear to me at least)
