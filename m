From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sun, 19 Jun 2022 11:12:34 +0000
Message-ID: <116473.c1159692590@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1159692590
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why do you create a `state` dir inside the `base` dir?

Primarily to ensure that octoprint has the required permissions in the parent folder of its `state` dir. Hence, during recovery octprint can move its `state` folder `/var/lib/octoprint/octoprint` to `/var/lib/octoprint/octoprint.bck` and create a new empty `state` folder.

> This way, it will create the `state` dir in `/var/lib/octoprint/octoprint`

Exactly. I have to admit that this is more a hack than a solution.

> If at all, this is an octoprint issue, since it tries to move the octoprint folder to a new temporary directory, where it doesn't (and IMO shouldn't) have access.

I guess octoprint somewhat assumes that it is installed & run by a normal user (with sudo access) and residing in `~/.octoprint`. Therefore, it also has access to the whole `~` directory and not just its `state` directory.
