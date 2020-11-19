From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent doesn't see python
Date: Thu, 19 Nov 2020 17:07:50 +0000
Message-ID: <104221.c730512431@nixpkgs.nixlore.dev>
In-Reply-To: <104221@nixpkgs.nixlore.dev>
References: <104221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104221#issuecomment-730512431
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was discussed previously, that Python is not needed during the build. It is needed only at runtime - and so it would be requested and needs to be supplied only during runtime.

Inclusion of Python into the closure would achieve nothing, since qBittorrent would search the Python interpreter in the user-system environment path.
If to include Python into the closure - it would be a dead weight, and so Nix after the build would detect that qBittorent does not links to Python and remove it from closure. And even if it would be forced - qBittorrent would search for the Python in system PATH.

Nix has no ability/field to mark "runtime-only" dependencies - so that is a person's responsibility.
