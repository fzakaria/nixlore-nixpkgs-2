From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.plex.package` has no effect on the version run
Date: Tue, 31 Aug 2021 12:56:28 +0000
Message-ID: <135724.c909211000@nixpkgs.nixlore.dev>
In-Reply-To: <135724@nixpkgs.nixlore.dev>
References: <135724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135724#issuecomment-909211000
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried overwriting plexRaw as well?
It took myself a long time, until I was able to overwrite the plex package.

What has worked for me:
There are two packages.
- pkgs.plex
- pkgs.plexRaw

The plex package inherits plexRaw -> you need to define the package version within plexRaw.
Overwriting the plex package did nothing in my case.

In case you want to look at a example: look into my repository! I'm overwriting plexRaw.
I'm always running the latest plex version to test it, before creating a version bump PR into nixpkgs.
