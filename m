From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 27 Jul 2022 15:50:55 +0000
Message-ID: <169143.c1196938316@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1196938316
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the reason it doesn't work with GDM on my system is because GDM is using the wayland backend by default and so no X is ever started. I don't know exactly though, I only traced this to the xsession wrapper, but didn't review what display managers call this unconditionally and which don't. I'll try to modify the title of the issue to more accurately reflect the current situation.

For now, it'd be nice to know that, in the case where it does get started, does it also get stopped properly when exiting the session or does it only get started once when the display manager starts?
