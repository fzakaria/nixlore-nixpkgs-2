From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 16:20:59 +0000
Message-ID: <242009.c1627393201@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627393201
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wonder what one should do if none of the platformTheme options fit them and they want only the plugin path handling.

No QT_QPA_PLATFORMTHEME and no QT_STYLE_OVERRIDE are the best choice for both KDE and GNOME as Qt has non-trivial platform theme defaulting logic and it has a good default for both of them. You may want to only have qgnomeplatform in the path to shadow the Qt's default gtk3 plugin (which is not the best choice for Qt 6.5+ as its default gtk3 plugin is more universal by using the proper gtk APIs rather than hacks as QGnomePlatform does and supports styling now).
