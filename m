From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: fix keyboard switching on GNOME wayland
Date: Sat, 14 May 2022 05:50:13 +0000
Message-ID: <172967.rc872935780@nixpkgs.nixlore.dev>
In-Reply-To: <172967.patch.45afe309b7dc@nixpkgs.nixlore.dev>
References: <172967@nixpkgs.nixlore.dev> <172967.patch.45afe309b7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172967#discussion_r872935780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/waylandkbd.patch b/pkgs/tools/misc/calamares/waylandkbd.patch
> @@ -0,0 +1,25 @@
> [...]
> +         cDebug() << "xkbmap selection changed to: " << m_selectedLayout << '-' << m_selectedVariant << "(added "
> +                  << m_additionalLayoutInfo.additionalLayout << "-" << m_additionalLayoutInfo.additionalVariant
> +                  << " since current layout is not ASCII-capable)";
> +@@ -227,6 +230,8 @@ Config::xkbApply()
> +     else
> +     {
> +         QProcess::execute( "setxkbmap", xkbmap_layout_args( m_selectedLayout, m_selectedVariant ) );
> ++        QProcess::execute( "bash", { "-c", "if command -v gsettings; then gsettings set org.gnome.desktop.input-sources sources \"[('xkb','" +

What does value returned by `xkbmap_layout_args` looks like? I might be better to pass this in as the first argument to bash and then use `$1` in bash to accidentally or mal-intended code injection.
