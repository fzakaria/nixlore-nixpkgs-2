From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.16.0 -> 0.16.4
Date: Tue, 07 Feb 2023 17:08:10 +0000
Message-ID: <215142.c1421120984@nixpkgs.nixlore.dev>
In-Reply-To: <215142@nixpkgs.nixlore.dev>
References: <215142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215142#issuecomment-1421120984
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @simensen, if you're talking about `launchd` operation via the `mutagen daemon register` command, then that Mutagen daemon should be running as your login user (not `root`), but it won't inherit any of the `PATH` manipulation that you might do in your shell initialization scripts.

There was a similar issue with the `docker` executable installed by Docker Desktop (see mutagen-io/mutagen#67).  I patched this by adding a set of [additional search paths](https://github.com/mutagen-io/mutagen/blob/7b8d68cbac7e938d02fb9cbc521faf981759936e/pkg/docker/docker_darwin.go#L9-L32) on macOS.

A similar approach would likely work for NixOS.  I'm not super familiar with NixOS and its packaging structure, so I don't know what the best path to include might be in that case.  Can you give me the 5 second summary of how the packages (as installed) might be stored on the filesystem?  I'm thinking it might also make sense to only include the NixOS `docker` path in the search criteria if the Mutagen daemon being run is also installed via the NixOS package manager.
