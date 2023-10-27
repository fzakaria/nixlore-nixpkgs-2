From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Fri, 27 Oct 2023 02:42:16 +0000
Message-ID: <207978.c1782199815@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1782199815
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two orthogonal issues being discussed here: having a generation script and implementing an updater script.

It should be possible to write a script that updates `tarballs.list` and runs `generate-expr-from-tarballs.pl`, if the generation script is kept. AFAIU, there is no such script right now and one has to manually check whether any of the packages needs an update?

I do think the generation script as it is right now is not optimal. I just went through the process of updating xorg-server (#263689). For even a single update, the script needs to download _all_ the tarballs, which is pointless IMO. 

> the X.org fonts and apps are almost never changed.

This is actually a reason for moving them out of the generation script. If they are never updated, why go through the process of downloading their tarballs and generating the nix expression every time.
