From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Sun, 25 Dec 2022 18:51:25 +0000
Message-ID: <203221.rc1056987157@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1056987157
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -17,6 +18,7 @@ with lib;
>  
>  let
>    sway = sway-unwrapped.override { inherit isNixOS enableXWayland; };
> +  swayBinary = if useSetcapWrapper then "sway-setcap" else "${sway}/bin/sway";

Not sure I like getting the binary from PATH. What do other packages do here?
