From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 22 Feb 2023 19:28:12 +0000
Message-ID: <217728.rc1114859043@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1114844731@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1114844731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1114859043
X-GitHub-Login: Kranzes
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

~~Which one do you suggest applying?~~ The patch seems better, is this something you are able to write for me as it seems to go a bit over my head?
