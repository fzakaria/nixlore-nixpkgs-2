From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Wed, 10 Feb 2021 12:39:28 +0000
Message-ID: <112520.rc573694514@nixpkgs.nixlore.dev>
In-Reply-To: <112520.patch.5937a4aff8cd@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev> <112520.patch.5937a4aff8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#discussion_r573694514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/x11-only.patch b/pkgs/applications/misc/spacefm/x11-only.patch
> @@ -0,0 +1,10 @@
> +--- a/src/main.c	2021-02-09 13:54:32.847364236 +0100
> ++++ b/src/main.c	2021-02-09 10:41:51.541203271 +0100
> +@@ -1350,6 +1351,7 @@
> +                 vfs_file_monitor_clean();
> +                 return 1;
> +             }
> ++            gdk_set_allowed_backends("x11");

In case this project is still maintained it might be useful to send this upstream independently of this pr.
