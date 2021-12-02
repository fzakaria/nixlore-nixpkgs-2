From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pantheon: manage user session with systemd
Date: Thu, 02 Dec 2021 01:31:07 +0000
Message-ID: <140429.rc760696985@nixpkgs.nixlore.dev>
In-Reply-To: <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
References: <140429@nixpkgs.nixlore.dev> <140429.patch.a4bca9aaef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140429#discussion_r760696985
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -168,8 +168,11 @@ in
>        services.udev.packages = [
>          pkgs.gnome.gnome-settings-daemon338
>        ];
> -      systemd.packages = [
> -        pkgs.gnome.gnome-settings-daemon338
> +      systemd.packages = with pkgs; [
> +        gnome.gnome-settings-daemon338

does it make sense to have both?
