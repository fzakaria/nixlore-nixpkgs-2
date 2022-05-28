From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: 3.2.2 -> 3.3.2
Date: Sat, 28 May 2022 21:51:35 +0000
Message-ID: <175080.rc884182228@nixpkgs.nixlore.dev>
In-Reply-To: <175080.patch.d61ce4445c35@nixpkgs.nixlore.dev>
References: <175080@nixpkgs.nixlore.dev> <175080.patch.d61ce4445c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175080#discussion_r884182228
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -37,64 +39,39 @@
> [...]
> +  patches = [ ./no-git.patch ];
>  
>    nativeBuildInputs = [
> +    autoreconfHook
>      intltool
> +    luajit52
>      pkg-config
> +    which # required, because otherwise, "make: *** No rule to make target '/build/source/lua', needed by '/build/source/src/libresrc/bitmap.h'."

Remove the unneeded comment. 
90% of the time `which` is needed just because every single developer around the world believes it is a standard tool.
