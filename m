From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sat, 01 Jan 2022 22:43:45 +0000
Message-ID: <147557.rc777145001@nixpkgs.nixlore.dev>
In-Reply-To: <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.patch.b2eb5f62a7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r777145001
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -152,6 +152,19 @@
>            compatibilty, but will be removed at a later date.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          If you are using Wayland you can choose to use the Ozone
> +          Wayland support in Chrome and several Electron apps by setting
> +          the environment variable <literal>NIXOS_OZONE=1</literal> (for

Not sure if `NIXOS_OZONE` is the best name because this is about Ozone/Wayland. Ozone is a platform abstraction layer and e.g. Ozone/X11 is the current default (the non-Ozone X11 implementation was removed). See https://chromium.googlesource.com/chromium/src/+/HEAD/docs/ozone_overview.md for more information.

Setting `NIXOS_OZONE` (or `NIXOS_OZONE_PLATFORM`) to the Ozone platform instead of `1` might be more helpful (-> `--add-flags "\''${NIXOS_OZONE:+\''--enable-features=UseOzonePlatform --ozone-platform=$NIXOS_OZONE}"`).

And just FYI: There's also a `--ozone-platform-hint` hint flag now that supports `auto` (but it should take a while until that's supported by all Electron apps so we probably shouldn't use it yet).
