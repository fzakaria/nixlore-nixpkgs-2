From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-sharp3: fixed build and removed broken flag.
Date: Sun, 12 Jul 2020 20:14:17 +0000
Message-ID: <92857.rc453358535@nixpkgs.nixlore.dev>
In-Reply-To: <92857.rc453071178@nixpkgs.nixlore.dev>
References: <92857@nixpkgs.nixlore.dev> <92857.rc453071178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92857#discussion_r453358535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk-sharp/3.0.nix b/pkgs/development/libraries/gtk-sharp/3.0.nix
> @@ -13,30 +13,29 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
>      mono glib pango gtk3 GConf libglade libgnomecanvas
>      libgtkhtml libgnomeui libgnomeprint libgnomeprintui gtkhtml libxml2
>    ];
> 
> +  patchPhase = ''
> +    substituteInPlace gtk/gui-thread-check/profiler/gui-thread-check.c \

You can just add `.patch` after the URL, for example, here you would fetch `https://github.com/mono/gtk-sharp/commit/c1b9bd4214b78dc426bc6e6a07c23a8ab4ab50ea.patch`
