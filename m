From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Tue, 14 Jun 2022 18:59:41 +0000
Message-ID: <163024.c1155605558@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-1155605558
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want this too and am willing to put energy into getting an implementation smoothed out. I have an existing Kopia repo that I use for non-NixOS devices and I'm now prioritizing implementing Kopia backup on the Nix Puddle.

A NixOS module is the obvious choice for this. I am also rather interested in a cross-platform module implementation using https://github.com/hercules-ci/flake-parts. Regardless, getting the NixOS module ironed out is the place to start.

Kopia has a few parts:

- The repository, which can be created remotely and requires no configuration on the storage node. In addition to snapshot data, it also stores users, acls, schedules, and various other config.
- The CLI, which can be used to perform configuration and one-shot operations against a repository.
- The server, which can stand in front of the repository providing access control, scheduled backups, etc
- The webui, which provides a UI for interacting with all parts of the system

There are a lot of details I'm glossing over (or don't completely understand). For instance, the WebUI/server API can only be accessed by a special blessed "server user" that you can pass in as an arg to `server start`.

It's a pretty giant config surface area, and it's not obvious the best way to wrap all the bits, so I would suggest that we approach this incrementally, starting with the most critical/obvious pieces and then looping back to get into the more detailed layers later.
