From: "cessen" <cessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar segfault after a background process finishes
Date: Wed, 21 Dec 2022 19:36:12 +0000
Message-ID: <170167.c1362005040@nixpkgs.nixlore.dev>
In-Reply-To: <170167@nixpkgs.nixlore.dev>
References: <170167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170167#issuecomment-1362005040
X-GitHub-Login: cessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clue that might help track this down:

1. I installed the full xfce4 desktop environment.  When running the whole environment, Thunar doesn't crash.
2. When running awesomewm without xfce4, however, Thunar still crashes.
3. When running awesomewm initially without xfce4, if you then run `xfce4-session` manually from the command line, then Thunar no longer crashes again.  And Thunar continues to not crash even after then killing `xfce4-session`.  (Although if I log out and log back in, it starts crashing again.)

So it seems to have something to do with something that `xfce4-session` (or something it launches) sets up, and which is transient across logins.  I haven't managed to narrow it down any further than that.

(Unfortunately, #3 above isn't a good stop-gap solution, because `xfce4-session` tries to takes over the session and screws a bunch of things up.)
