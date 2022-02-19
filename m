From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 19 Feb 2022 20:27:27 +0000
Message-ID: <147559.rc810534173@nixpkgs.nixlore.dev>
In-Reply-To: <147559.r887964206@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev> <147559.r887964206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#discussion_r810534173
X-GitHub-Login: lopsided98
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

Is this still necessary now that the bash patches have been merged?
