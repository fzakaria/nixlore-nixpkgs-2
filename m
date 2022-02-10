From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With nix options changes, first substituter is always cache.nixos.org
Date: Thu, 10 Feb 2022 08:58:28 +0000
Message-ID: <158356.c1034657661@nixpkgs.nixlore.dev>
In-Reply-To: <158356@nixpkgs.nixlore.dev>
References: <158356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158356#issuecomment-1034657661
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a git bisect, I found that the behavior changed with commit 4a9d9928dc01421b878cfe4a16961c1e4862d846

Prior to this and the renaming, `nix.binaryCaches = [ "http://10.42.42.150/" ];` used to work as expected but after, it adds `https://cache.nixos.org/` first in the list.
