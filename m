From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: init
Date: Sun, 15 Jan 2023 19:35:28 +0000
Message-ID: <210790.c1383232967@nixpkgs.nixlore.dev>
In-Reply-To: <210790@nixpkgs.nixlore.dev>
References: <210790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210790#issuecomment-1383232967
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This actually does not work as the gitea service is currently written since the `gitea` binary name is hardcoded in even when the packages are switched out. Forgejo uses a `forgejo` binary.

Perhaps the module can be refactored to use `lib.getExe cfg.package` then everywhere instead of `"${cfg.package}/bin/gitea"` then? I don't see an immediate reason to add a new module for now, especially if it's mostly a copy of the gitea module
