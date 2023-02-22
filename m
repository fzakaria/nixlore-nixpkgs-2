From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 22 Feb 2023 19:14:51 +0000
Message-ID: <217728.rc1114844731@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1114844731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,79 @@
> [...]
> -    "--with-release-file=/etc/os-release"
> -    "--with-runtimedir=/run"
> -    "--with-systemdunitdir=${placeholder "out"}/etc/systemd/system"
> -    "--without-rhgb-compat-link"
> -    "--without-system-root-install"
> -    "ac_cv_path_SYSTEMD_ASK_PASSWORD_AGENT=${lib.getBin systemd}/bin/systemd-tty-ask-password-agent"
> +  mesonFlags = [
> +    #"-Dlogo=/etc/plymouth/logo.png" # ERROR: Tried to install symlink to missing file /etc/plymouth/logo.png

We will either need to introduce [`sysconfdir_install` patch](https://github.com/NixOS/nixpkgs/blob/d0c43b82f91b83aa4e294e4788916b2a38007e64/pkgs/os-specific/linux/firmware/fwupd/default.nix#L133-L138), or use [`DESTDIR` relocation hack](https://github.com/NixOS/nixpkgs/blob/d0c43b82f91b83aa4e294e4788916b2a38007e64/pkgs/desktops/gnome/core/gdm/default.nix#L141-L164).
