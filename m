From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qimgv` fails to build
Date: Sat, 19 Nov 2022 00:46:19 +0000
Message-ID: <201830.c1320708648@nixpkgs.nixlore.dev>
In-Reply-To: <201830@nixpkgs.nixlore.dev>
References: <201830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201830#issuecomment-1320708648
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected it to b97cda7d44aa78fe915df7b0c18e3d6ed9edd157:
```
b97cda7d44aa78fe915df7b0c18e3d6ed9edd157 is the first bad commit
commit b97cda7d44aa78fe915df7b0c18e3d6ed9edd157
Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
Date:   Tue Nov 15 20:58:01 2022 +0100

    mpv-unwrapped: 0.34.1 -> 0.35.0

 pkgs/applications/video/mpv/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)
```
I'll try to update it to use the new API, but no promises.

In the meantime, you should be able to override `mpv` to go back to v0.34.1.

EDIT: Appears to already be fixed upstream (at least the error mentioned in this issue), so I'll see about updating to the unstable version.
