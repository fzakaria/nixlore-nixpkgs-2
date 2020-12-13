From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sun, 13 Dec 2020 05:11:19 +0000
Message-ID: <100774.rc541847238@nixpkgs.nixlore.dev>
In-Reply-To: <100774.rc541675309@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.rc541675309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r541847238
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -654,6 +660,7 @@ self: super:
>            "--with-xkb-bin-directory=${self.xkbcomp}/bin"
>            "--with-xkb-path=${self.xkeyboardconfig}/share/X11/xkb"
>            "--with-xkb-output=$out/share/X11/xkb/compiled"
> +          "--with-log-dir=/var/log"

It defaults to $out/var and that seems to get hard-coded into the binary IIRC. Not a good location for trying to write logfiles, especially when a write failure causes a crash ;)
