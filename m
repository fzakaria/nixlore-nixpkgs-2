From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Mon, 09 May 2022 12:53:27 +0000
Message-ID: <172016.c1121061728@nixpkgs.nixlore.dev>
In-Reply-To: <172016@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#issuecomment-1121061728
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you can get raw `builtin:buildenv` to ignore conflicts ever:

```
; nix-env -i ./result-doc ./result-2/
replacing old 'nginx-1.20.2'
replacing old 'nginx-doc-unstable-2022-05-05'
installing 'nginx-1.20.2-doc'
installing 'nginx-doc-unstable-2022-05-05'
building '/nix/store/9vgqcx323kry3igxdpl5v4p1si2hdcda-user-environment.drv'...
error: packages '/nix/store/jbh9lcyn99cb6aiql4cyb0x3g5gvml83-nginx-doc-unstable-2022-05-05/share/doc/nginx/en/donation.html' and '/nix/store/6wnb0dyd96yfcwgz59wfjiwvgawwffq7-nginx-1.20.2-doc/share/doc/nginx/en/donation.html' have the same priority 5; use 'nix-env --set-fla
g priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
error: packages '/nix/store/jbh9lcyn99cb6aiql4cyb0x3g5gvml83-nginx-doc-unstable-2022-05-05/share/doc/nginx/en/donation.html' and '/nix/store/6wnb0dyd96yfcwgz59wfjiwvgawwffq7-nginx-1.20.2-doc/share/doc/nginx/en/donation.html' have the same priority 5; use 'nix-env --set-fla
g priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/9vgqcx323kry3igxdpl5v4p1si2hdcda-user-environment.drv' failed with exit code 1
error: build of '/nix/store/9vgqcx323kry3igxdpl5v4p1si2hdcda-user-environment.drv' failed
; file /nix/store/6wnb0dyd96yfcwgz59wfjiwvgawwffq7-nginx-1.20.2-doc/share/doc/nginx/en/donation.html
/nix/store/6wnb0dyd96yfcwgz59wfjiwvgawwffq7-nginx-1.20.2-doc/share/doc/nginx/en/donation.html: symbolic link to /nix/store/jbh9lcyn99cb6aiql4cyb0x3g5gvml83-nginx-doc-unstable-2022-05-05/share/doc/nginx/en/donation.html
; file /nix/store/jbh9lcyn99cb6aiql4cyb0x3g5gvml83-nginx-doc-unstable-2022-05-05/share/doc/nginx/en/donation.html
/nix/store/jbh9lcyn99cb6aiql4cyb0x3g5gvml83-nginx-doc-unstable-2022-05-05/share/doc/nginx/en/donation.html: HTML document, Unicode text, UTF-8 text, with very long lines (2499)
```
