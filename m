From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: allow gonic to perform non-local DNS resolution
Date: Mon, 02 Oct 2023 15:48:54 +0000
Message-ID: <258486.c1743269993@nixpkgs.nixlore.dev>
In-Reply-To: <258486@nixpkgs.nixlore.dev>
References: <258486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258486#issuecomment-1743269993
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On systems using `systemd-resolved`, `/etc/resolv.conf` can be a symlink to `/run/systemd/resolve/stub-resolv.conf`, does this still work in that case?

If you want to go down that rabbit hole, we also need to make sure other non-glibc nss modules need to work too, so `/run/nscd/socket` needs to be accessible.
