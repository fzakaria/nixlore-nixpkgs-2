From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 30 Jun 2023 20:45:14 +0000
Message-ID: <240780.rc1248271731@nixpkgs.nixlore.dev>
In-Reply-To: <240780.rc1248207137@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.rc1248207137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1248271731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -116,6 +116,37 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
> [...]
> +  nautilus-open-any-terminal
> +];
> +services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
> +  nautilus-open-any-terminal
> +];
> +```
> +
> +In fact, any package that includes a python script at `/share/nautilus-python/extensions`, will provide a nautilus Python extension. Other examples include:

That addition to `pathsToLink` is already made if `services.gnome.core-utilities` is enabled. Perhaps this behavior should be documented as well?
