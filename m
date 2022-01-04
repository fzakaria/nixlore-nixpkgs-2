From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 19:56:00 +0000
Message-ID: <153386.c1005125847@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005125847
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see what has changed since NixOS/nix#904 that would justify going back to the bad old situation. I feel that identical source trees should have the same store path, i.e. it shouldn't matter whether a source tree is produced by `builtins.fetchTree`, Nixpkgs `fetchzip`, `fetchFromGitHub`, `fetchgit` etc. This minimizes disk space consumption and unnecessary rebuilds because e.g. a local `nix-build` of a project and Hydra disagree on the name of a source tree.
