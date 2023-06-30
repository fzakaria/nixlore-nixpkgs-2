From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 30 Jun 2023 19:06:38 +0000
Message-ID: <240780.rc1248203385@nixpkgs.nixlore.dev>
In-Reply-To: <240780.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1248203385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -116,6 +116,37 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
>  So you have to enable them manually with an Extensions application.
>  It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for this on `org.gnome.shell.enabled-extensions`, but that will only influence the default value.
>  
> +## Nautilus Extensions {#sec-gnome-nautilus-extensions}
> +
> +Nautilus extensions can add additional functionality to Nautilus, usually via the right-click menu. Some of these extensions are dynamically loaded from `$NAUTILUS_4_EXTENSIONS_DIR` environment variable, which is automatically set if [](#opt-services.gnome.core-utilities.enable) is true (enabled by default if gnome is enabled).

The environment variable is an implementation detail so I am not sure we should expose it. Ideally, we would drop it in favour of Nautilus wrapper package.
