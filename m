From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stage 2 System Failure with Syncthing and update-users-groups.pl with user home symlink
Date: Sat, 19 Aug 2023 07:53:06 +0000
Message-ID: <246235.c1684885101@nixpkgs.nixlore.dev>
In-Reply-To: <246235@nixpkgs.nixlore.dev>
References: <246235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246235#issuecomment-1684885101
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we find the potential for system failure again in rtorrent.nix attempting to default use datadir as the homedir

https://github.com/NixOS/nixpkgs/blob/065ef59d08937d5c7875b21c9b54d0514bef3910/nixos/modules/services/torrent/rtorrent.nix#L109

If the datadir (aka homedir) is on a disconnected external drive, or drive that has yet to be decrypted, then the entire system fails to properly load.
