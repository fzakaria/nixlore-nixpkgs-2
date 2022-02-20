From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sun, 20 Feb 2022 03:48:30 +0000
Message-ID: <147559.rc810565478@nixpkgs.nixlore.dev>
In-Reply-To: <147559.rc810534173@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev> <147559.rc810534173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#discussion_r810565478
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -383,7 +345,23 @@ in
> [...]
> +                # Unfortunately, Bash is incompatible with libnss_systemd.so:
> +                # https://www.mail-archive.com/bug-bash@gnu.org/msg24306.html
> +                # Hence the wrapping of ssh is done here as a mounted path,
> +                # because Nixpkgs' wrapping of syncoid enforces the use
> +                # of the ${pkgs.openssh}/bin/ssh path.
> +                # This problem does not arise on NixOS systems where stdenv.hostPlatform.libc == "musl",
> +                # because then Bash is built with --without-bash-malloc
> +                ("${pkgs.writeShellScript "ssh-with-support-for-DynamicUser" ''

Indeed it's no longer needed, I've removed it. Thanks.
