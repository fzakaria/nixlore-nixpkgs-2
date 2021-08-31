From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.plex.package` has no effect on the version run
Date: Tue, 31 Aug 2021 14:49:13 +0000
Message-ID: <135724.c909308838@nixpkgs.nixlore.dev>
In-Reply-To: <135724@nixpkgs.nixlore.dev>
References: <135724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135724#issuecomment-909308838
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peperunas I can't speak for the Nix project as a whole, but I can speak for myself and my own experience regulary updating the plex package. This comment is going to describe the process of a version update in nixpkgs. It should explain, why I personally think there is a good reason not to add another plex Version to NixPkgs.

I'm tracking all the version updates, plex publishes.
There are a lot!

Package maintianers manually have to commit every version bump into the repositories.
nixpkgs has a lot of open PR's - it's a lot of work for the maintainers to go through them.

As soon as plex has a new public (stable) release, I create a PR. Most of the time, I create the PR within a few hours after plex publishes the version to their custom Debian repository. Most of the time, we need 12-72 hours untill the update gets merged into the master branch. After that, the nixos-unstable branch needs to get updated... That causes a small delay as well.
Are you using plex from the nixos-unstable branch or are you using 21.05? I would say, that with the unstable branch, the updates are ~ 5 days behind the release. As it seems, we are currently not backporting plex updates into 21.05. You need to use plex from the unstable branch to get regular updates.

Plex publishes a lot of updates.
Take a look at: https://forums.plex.tv/t/plex-media-server/30447/
Sometimes, we still have an open PR while plex releases the next version.

Talking about the "plex pass version":
Plex pass users are getting beta versions early. It's very usual, to exclude beta packages from package repositories.
Including such a "plex-pass.nix" package, would at least double the number of plex version update PR's (not every beta release gets released as a stable version).
Also: chances are high, that the version is allready outdated, the moment it get's merged into nixos-unstable.
I get it: you are a PlexPass user (I have one too). You would like to receive the newest beta versions. But I personally don't think, it's pracical for a project like nixpkgs.
PR's need to get cretated,  tested & merged. That takes time and ressources!

Also: we are using NixOS: it's pretty easy to use your own custom plex package with the newest releases ;)

Did I helped you solving your problem with plexRaw?
In this case: could you please close the issue?

In case you need additional help with plex & nixos: feel free to contact me.
Depending on your setup, it should help to pin pkgs.plex to the unstable branch.
