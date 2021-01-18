From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Mon, 18 Jan 2021 16:21:22 +0000
Message-ID: <109647.rc559677893@nixpkgs.nixlore.dev>
In-Reply-To: <109647.rc559656122@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev> <109647.rc559656122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#discussion_r559677893
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
>      ./load-configuration-from-etc.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace sway/config.c --replace '"swaybg"' '"${swaybg}/bin/swaybg"'

> I'm not entirely sure how we would do this with a patch, since it has to be dynamic?

Oh, forgot about that. IIRC we have a dedicated function(?) for that (replacing patterns like `@swaybg@` in patches) but I forgot the name :o
**Edit:** `substituteAll` does this, an example is in `pkgs/development/libraries/wayland/default.nix`.

Anyway, what I mainly wanted to say is that I might convert this into a patch in the future in case it will make things easier to maintain but for now it LGTM (but I realize now that I completely failed to properly state that in my initial nitpick, sorry about that).
