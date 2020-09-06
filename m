From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 06 Sep 2020 10:56:41 +0000
Message-ID: <97146.c687756152@nixpkgs.nixlore.dev>
In-Reply-To: <97146@nixpkgs.nixlore.dev>
References: <97146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97146#issuecomment-687756152
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to be able to find it on Hydra but FWIW building `stdenv` shows that `cmake-boot` is also broken on Darwin.

I ran a bisect which pointed to https://github.com/NixOS/nixpkgs/pull/93560 but I don't really understand the changes (or know anything about Darwin) to know how to fix it (other than reverting those changes completely).

EDIT: oops, page didn't refresh so I didn't see vcunat's comment.
EDIT: I fixed `texinfo` by adding `gettext` on Darwin which seems to have the `libintl` stuff on that platform.
