From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPD fails to start
Date: Mon, 16 Jan 2023 18:55:59 +0000
Message-ID: <211103.c1384440770@nixpkgs.nixlore.dev>
In-Reply-To: <211103@nixpkgs.nixlore.dev>
References: <211103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211103#issuecomment-1384440770
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the problem was that `/var/lib/mpd/music/` and `playlists/` were a symlink, which at some point became unsupported.
setting `musicDirectory` and `playlistDirectory` fixed it
