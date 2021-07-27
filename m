From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpodder: Crash and coredump when trying to import OPML file
Date: Tue, 27 Jul 2021 06:38:38 +0000
Message-ID: <131558.c887252639@nixpkgs.nixlore.dev>
In-Reply-To: <131558@nixpkgs.nixlore.dev>
References: <131558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887252639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be schemas from gtk3 if it crashes on trying to open file
chooser.

On Tue, 27 Jul 2021, 07:35 Jörg Thalheim, ***@***.***> wrote:

> Looks like something on my system sets the right environment variable to
> prevent this crash:
>
> $ echo $XDG_DATA_DIRS
> /nix/store/fpgc9isc9xvplqs42igkjlbx5h6w8vvp-hicolor-icon-theme-0.17/share:/nix/store/ha6mc8rxmbhwz18psraf4x8bh1h4qbzd-rofi-1.6.1/share:/nix/store/1z87pyc9apyxbnzjgcz4s1c5sxc0c174-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27:/nix/store/lh4yk98b8d1qqnd74cqj9xy00hra870p-desktops/share:/home/joerg/.nix-profile/share:/etc/profiles/per-user/joerg/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
>
> I tried to add dconf, gsettings-desktop-schemas and hicolor-icon-theme but
> nothing seems to be picked up by the gappsWraphook. Maybe @jtojnar
> <https://github.com/jtojnar> has a better idea?
>
> The crash only happens when I do --pure with nix-shell.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887223688>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY6VHJZBC4CQ46CIW5LTZZASLANCNFSM5A7URZJQ>
> .
>
