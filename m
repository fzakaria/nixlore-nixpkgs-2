From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gdk-pixbuf support avif
Date: Mon, 02 Nov 2020 14:53:12 +0000
Message-ID: <102189.rc516025647@nixpkgs.nixlore.dev>
In-Reply-To: <102189.patch.74dedc3d9634@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev> <102189.patch.74dedc3d9634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189#discussion_r516025647
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/thumbnailer b/pkgs/development/libraries/libavif/thumbnailer
> @@ -0,0 +1,5 @@
> +[Thumbnailer Entry]
> +TryExec=@bindir@/gdk-pixbuf-thumbnailer
> +Exec=@bindir@/gdk-pixbuf-thumbnailer -s %s %u %o

As discussed on [IRC](https://logs.nix.samueldr.com/nixos-gnome/2020-11-02#1604328446-1604328578;), you will need to generate a `loaders.cache` file and pass it to the program through environment.
