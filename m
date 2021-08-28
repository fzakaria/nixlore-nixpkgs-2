From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sat, 28 Aug 2021 11:40:45 +0000
Message-ID: <127367.c907614437@nixpkgs.nixlore.dev>
In-Reply-To: <127367@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#issuecomment-907614437
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally you should not rely on external variables inside systemd unit 

Yeah, but since in `xdg-user-dirs` case the actual configuration is done by placing files using `environment.etc`, you never set variables yourself, it is not _that_ obvious that you rely on env variable to be set, so the option description should note this.

Also users won't even know that this has something to do with systemd units without looking at the source code. So something along the lines of "This uses systemd-xdg-autostart-generator, which creates user service for each desktop entry. Each service name begins with `app-`" 

> The startup phase is not supported by systemd yet. So explicitly setting it would make the desktop file be skipped.

This one should def be noted, _silently_ skipping files is big a problem.

So, basically mention all of this in the description. 
Other than that, this PR is great, i didn't even know that systemd could do this before. (c)
