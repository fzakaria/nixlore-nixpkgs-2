From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Git 2.31.0 maintenance support
Date: Tue, 16 Mar 2021 12:55:41 +0000
Message-ID: <116512.c800234703@nixpkgs.nixlore.dev>
In-Reply-To: <116512@nixpkgs.nixlore.dev>
References: <116512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116512#issuecomment-800234703
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I have to ask the obvious question: Do we really need a Nix module for that?

From the GitHub blog:
> …and, you’re stuck. Now you’ve got to wait for Git to finish running git gc --auto before you can get back to work.

I don't remember this being a problem on Linux because it runs on the background and `man git-gc` confirms this:
> gc.autoDetach
> Make git gc --auto return immediately and run in background if the system supports it. Default is true.

This is the behaviour that I'm used to.

git-maintenance can still be useful (e.g. pre-fetching) but I wonder how many users actually need or even want that.
IMO the main problem is that git-maintenance seems to rely on cron (s. https://git-scm.com/docs/git-maintenance#_background_maintenance_on_posix_systems) so it shouldn't work on NixOS as intended (unless there is a fallback for systemd user timers). So IMO we certainly shouldn't implement more than a systemd user timer+service that use `maintenance.repo` so that `git maintenance start`, etc. work as usual (and it seems even better to wait until upstream supports this). Just my opinion though.
