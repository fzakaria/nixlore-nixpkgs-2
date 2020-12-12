From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sat, 12 Dec 2020 02:52:11 +0000
Message-ID: <106689.rc541483593@nixpkgs.nixlore.dev>
In-Reply-To: <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev> <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#discussion_r541483593
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -443,6 +442,23 @@ in {
> [...]
> +          Bacula daemons (the File daemon and Storage daemon), you must
> +          ensure that the Name given to each daemon is unique so that the
> +          temporary filenames used do not collide.
> +
> +          The working directory specified must already exist and be readable
> +          and writable by the Bacula daemon referencing it.
> +        '';
> +        default = "/var/lib/bacula";

Kept the default value the same as before.
Why?  If the user doesn't add a workingDirectory entry to their configuration.nix then nothing will change.
