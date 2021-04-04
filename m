From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: update breaking ffmpeg transcoding
Date: Sun, 04 Apr 2021 15:31:18 +0000
Message-ID: <103218.c813052766@nixpkgs.nixlore.dev>
In-Reply-To: <103218@nixpkgs.nixlore.dev>
References: <103218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103218#issuecomment-813052766
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other Nix noobs like me looking for a fix to the problem, here's how to find the path to the new ffmpeg binary to set it in Jellyfin's admin interface:

1. run `systemctl status jellyfin`

   This will show you the path to the `jellyfin.service` file in the nix store.

2. `cat /nix/store/the_hash_for_jellyfin.service/jellyfin.service`

   This will show you the path to the `jellyfin` wrapper script in the nix store

3. `cat /nix/store/path_to_wrapper_script/bin/jellyfin`

   This script contains the full path to the currently used ffmpeg binary for this derivation

Of course if anyone has a more efficient nix-something one-liner to do the same thing, I'd be happy to learn about it :)
