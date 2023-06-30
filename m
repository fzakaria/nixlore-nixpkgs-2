From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 30 Jun 2023 20:57:14 +0000
Message-ID: <240780.rc1248280478@nixpkgs.nixlore.dev>
In-Reply-To: <240780.rc1248200034@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.rc1248200034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1248280478
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -116,6 +116,37 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
> [...]
> +environment.systemPackages = with pkgs; [
> +  gnome.nautilus-python
> +  nautilus-open-any-terminal
> +];
> +services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
> +  nautilus-open-any-terminal
> +];
> +```

> This should probably go to a separate section, as it is not specific to GNOME extensions.

Agree. I added that to the examples subsection.

> Though we will hopefully remove the option soon in favour of dconf module so perhaps it is not needed.

Ideally :) But until then, let's document what is the current behavior...
