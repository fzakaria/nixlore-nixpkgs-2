From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 25 Apr 2021 08:28:45 +0000
Message-ID: <119719.c826282483@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-826282483
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm grateful for someone more stubborn than me also attempting to package this piece of unfortunately made-difficult-to-package-by-upstream software grimacing. I've been trying to do this myself since quite a while, but never managed to finish it, thanks for being more disciplined.

:smile: Thank you for your thorough review!

> Feel free to add me as a maintainer for all things seafile, as shared maintainership decreases the burden. Once I've added mysql support I am planning to actually use this myself as well.

:+1: this would be really nice

> I've had the impression so far that a lot of seafile relies on a certain, semi-documented directory structure given in the distributed binaries. Did you manage to get around that hierarchy, or how does this work in my approach? I tried to package all components [according to the structure used by upstream](https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/seafile-server/default.nix#L136) and haven't found anything similar in your code.

This probably comes from [seafile-controller](https://github.com/haiwen/seafile-server/blob/master/controller/seafile-controller.c) which expects to find all the components behind the same directory structure.
My first attempt was to reproduce the upstream structure but then I stumbled upon this component and thought it would be easier to let systemd do the job.
Diverging from upstream is an additional maintenance burden but I feel that is this specific case it makes things much simpler **not** to use their component.
seahub also complains when it doesn't share the same data directory than seafile-server, but this one is already solved by letting them share that directory.

> One important thing I'd consider to be a blocker if not considered already is how to handle update migrations. Do you already have an idea how to handle version updates, their db migrations and other modifications? Upstream's imperative approach is to look step-wise manually execute all `upgrade/upgrade_<version>_<version+1>.sh` scripts to get from an old version to the current one. As with NixOS the installation of a new version is not always a concise, deliberate thing, this needs to be automated. My idea is to persist the version reflecting the data state (e.g. db schema), compare that with the version of the installed nixpkg and, if necessary, parse the version number to step-wise execute all necessary update scripts in order to bring the data schema, settings, and everything else to the newest version. An important thing to consider is that this needs to work even when skipping versions in-between.

I've not invested too much time on this yet. So far the init task uses a semaphore file to make sure it's executed only once.
This file [contains the version of seafile](https://github.com/NixOS/nixpkgs/pull/119719/files#diff-572c464e17125d710f133a40a49ea350572f4a9a2a23c3ab3c571f6ca1fcb98bR214) (the same is done for seahub).
The idea would be to enforce n+1 upgrade by comparing the state with the package version.
We could use stateVersion to prevent major upgrades from happening (something like what [nextcloud](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L410) does).

Looking at [an upstream upgrade script](https://github.com/haiwen/seafile-server/blob/master/scripts/upgrade/upgrade_7.1_8.0.sh), a lot of things are related to asset/media handling which is easily reproducible and mostly unrelated to the version.
As for database migrations, the script call a python [helper](https://github.com/haiwen/seafile-server/blob/d1e57781b5aaae1f798db9b4fa997d46414e66cb/scripts/upgrade/db_update_helper.py#L265) which mostly determine whether the app relies on mysql or sqlite and run the [sql scripts](https://github.com/haiwen/seafile-server/tree/master/scripts/upgrade/sql/8.0.0) accordingly.
This doesn't seem too hard to reproduce in a more nix-friendly way, similarly to [what is done for the initial setup](https://github.com/NixOS/nixpkgs/pull/119719/files#diff-572c464e17125d710f133a40a49ea350572f4a9a2a23c3ab3c571f6ca1fcb98bR209-R213).
I imagine it would be similar with mysql, provided that the db server is running during setup.
