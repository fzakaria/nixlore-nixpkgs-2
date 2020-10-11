From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 11 Oct 2020 07:02:54 +0000
Message-ID: <98316.c706660635@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-706660635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through all the commits and all the associated upstream changelogs and it looks good, only few small changes were needed. I either pushed them or added them as cards to the project.

The main concern is still the GDM patch for installation `sysconfdir`. I looked into it a bit and realized it will be even bigger mess than initially expected, since there are so many variables using it. What is worse, writes to `/etc` actually succeed in the sandbox so we would need to make the directory read-only before installation. I am considering just `sed`ing the `build.ninja` file.

Next, support for Tracker 3 was added to GTK 3 but it requires depending on libtracker-sparql-3.0 instead of using D-Bus API like with Tracker 2. It is disabled by default because of possible symbol clash with apps linking against Tracker 2. https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/1945

Then, gnome-screenshot made X11 dependency optional, should we remove it? https://gitlab.gnome.org/GNOME/gnome-screenshot/-/merge_requests/27

Once someone reviews the latest commits, I can rebase it and deal with the meta-squash commits.
