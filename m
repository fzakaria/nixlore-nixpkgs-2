From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 08 Dec 2025 09:46:33 +0000
Message-ID: <216245.c3625982977@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3625982977
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what's at fault but I suspect it's the python wrapper. If anyone has more experience with python/wrapping/polkit auth, I could use some help.

~~The short answer is `lib/howdy-gtk/init.py` doesn't have executable bit 😅~~

~~Wait, it's not~~

Okay, it is but we still have more problems.
https://github.com/boltgolt/howdy/blob/master/howdy-gtk/src/window.py#L121
https://github.com/barneygale/elevate/blob/master/elevate/posix.py#L51

It is just using pkexec to re-execute current argv0. And it's only passing down arguments, not environment variables 🥶
