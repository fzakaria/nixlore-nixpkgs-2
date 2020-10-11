From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 11 Oct 2020 07:43:19 +0000
Message-ID: <98316.c706665106@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-706665106
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main concern is still the GDM patch for installation sysconfdir. I looked into it a bit and realized it will be even bigger mess than initially expected, since there are so many variables using it. What is worse, writes to /etc actually succeed in the sandbox so we would need to make the directory read-only before installation. I am considering just seding the build.ninja file.

Yeah, I came to a similar conclusion that it's just too interconnected to bother handling. Though the bit needing nuke the path because of that scary script to find X directories is something I wanted to fix for them https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-703216363. I saw a thumbs up, but I was wondering if you had any commentary on the evaluation. Currently I'm a :+1: on the sed to build.ninja.


> Next, support for Tracker 3 was added to GTK 3 but it requires depending on libtracker-sparql-3.0 instead of using D-Bus API like with Tracker 2. It is disabled by default because of possible symbol clash with apps linking against Tracker 2. https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/1945

I wonder how much bigger that would make gtk3 in terms of closure size? TBH I would've preferred using DBus API like Tracker 2

> Then, gnome-screenshot made X11 dependency optional, should we remove it? https://gitlab.gnome.org/GNOME/gnome-screenshot/-/merge_requests/27

I would guess that would make the program non functional in X? I think because we still have the xorg session, and there could be users outside of gnome it would be best to not disable it. Probably just future planning.
