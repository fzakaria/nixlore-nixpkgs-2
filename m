From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srain: 1.3.2 -> 1.4.0
Date: Mon, 09 May 2022 14:38:04 +0000
Message-ID: <172197.rc868088630@nixpkgs.nixlore.dev>
In-Reply-To: <172197.patch.56481a2ecc84@nixpkgs.nixlore.dev>
References: <172197@nixpkgs.nixlore.dev> <172197.patch.56481a2ecc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172197#discussion_r868088630
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
>      libsoup
>      libsecret
>      openssl
> +    gnome.adwaita-icon-theme

Icon themes are no longer picked up by `wrapGAppsHook` by default, so this won't work any more (#163623).

```suggestion
```
*(Also remove `gnome` from args)*

If the icon is hardcoded by the app (sample case [here](https://github.com/alainm23/planner/blob/9d1c710e2b528c12fa4e28b84035a838d3153d05/src/Application.vala#L137)), to ensure the icon theme is there you need to follow the [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging) to prefix `XDG_DATA_DIRS` with `XDG_ICON_DIRS`. Otherwise most DEs should have a icon theme preinstalled by default and users can use icon themes of their own choice.
