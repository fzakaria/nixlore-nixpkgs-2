From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Thu, 23 Feb 2023 02:11:01 +0000
Message-ID: <217728.rc1115178533@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1115178533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,96 @@
> [...]
> -    "ac_cv_path_SYSTEMD_ASK_PASSWORD_AGENT=${lib.getBin systemd}/bin/systemd-tty-ask-password-agent"
> +    "-Dlogo=/etc/plymouth/logo.png"
> +    "-Dbackground-color=0x000000"
> +    "-Dbackground-start-color-stop=0x000000"
> +    "-Dbackground-end-color-stop=0x000000"
> +    "-Drelease-file=/etc/os-release"
> +    "-Dtracing=true"
> +    "-Dupstart-monitoring=true"

Some of these are probably useless. upstart was IIRC a service manager used by Ubuntu in ancient past before systemd. And I believe someone mentioned in the past on one of the  the previous PRs that there were some issues with freetype. But it looks like it is now [enabled by default](https://gitlab.freedesktop.org/plymouth/plymouth/-/blob/7302b49da8b98d01ab82d23e5be74146065cffd8/meson_options.txt#L68) so probably it is fine now and the flag is redundant.
