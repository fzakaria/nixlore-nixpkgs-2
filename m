From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Load user's login shell environment for graphical sessions
Date: Wed, 24 May 2023 15:40:33 +0000
Message-ID: <187191.c1561399521@nixpkgs.nixlore.dev>
In-Reply-To: <187191@nixpkgs.nixlore.dev>
References: <187191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187191#issuecomment-1561399521
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure **something has changed in how NixOS creates users**, and I suspect it's related to this issue. In the past, a `user.users` setting in `configuration.nix` would result in the user's home directory being created and populated with `.bash_profile` (among other files) that invokes `.bashrc`. That was the case about a year or so ago, when I last built my system from scratch. I have never written a `.bash_profile` on any machine/distro I've used, it (and/or .profile) was always already there. 

But I rebuilt my system from scratch again this week, and was very confused when I logged into one of the virtual terminals (e.g. Ctrl+Alt+F1) and none of my aliases were recognised. Eventually I discovered that this file wasn't automatically created.
