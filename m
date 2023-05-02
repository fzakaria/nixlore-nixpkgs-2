From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix NSS name service (libnss_8.so) is incompatible with Debian/Ubuntu
Date: Tue, 02 May 2023 15:07:05 +0000
Message-ID: <229486.c1531646008@nixpkgs.nixlore.dev>
In-Reply-To: <229486@nixpkgs.nixlore.dev>
References: <229486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229486#issuecomment-1531646008
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashgillman so `/var/run/nscd/socket` does exist?

Can you see anything geting sent over the wire, when you `sockdump /var/run/nscd/socket` (see `nixos/tests/nscd.nix` for an example)?

nscd sometimes is a bit unstable, it might be stuck, and glibc very quick to give up, which is why NixOS switched to nsncd (and we're working on getting host lookup support upstreamed into it).
