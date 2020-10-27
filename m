From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon should manage user session with systemd
Date: Tue, 27 Oct 2020 07:14:32 +0000
Message-ID: <101817.c717039574@nixpkgs.nixlore.dev>
In-Reply-To: <101817@nixpkgs.nixlore.dev>
References: <101817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101817#issuecomment-717039574
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, if I understand it correctly, under Wayland the user session is supposed to be managed by a user instance of system

No necessarily. The wayland session of GNOME used to be without user services, an it could be for Pantheon as well if there's reason to still distribute it even if not default in the future.

>  I see pieces of GNOME 3.36 all around 

Currently both the settings-daemon and mutter are forks with patches at 3.34 to support Pantheon. Those two pieces of software need compatibility packages at pinned versions to support Pantheon properly, as they can't work as fast as GNOME breaks API every release, so we have to wait a bit for them to get the chance to catch up to port to newer libmutter versions. Though sometimes, if they break API, they don't have to make changes. But for the past several releases that for sure wasn't the case. I believe there's comments in nixpkgs where these packages are called with more terse explanation.
Anyways, I'm currently Q.A'ing support for 3.36 and it seems to work good aside from a weird bug with firefox that I have to look into.
