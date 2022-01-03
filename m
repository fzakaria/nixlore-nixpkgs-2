From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimPackages.pixie: 1.1.3 -> 3.1.2
Date: Mon, 03 Jan 2022 11:09:04 +0000
Message-ID: <153233.c1004019831@nixpkgs.nixlore.dev>
In-Reply-To: <153233@nixpkgs.nixlore.dev>
References: <153233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153233#issuecomment-1004019831
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems for `propagatedBuildInputs` `$input/nix-support/propagated-build-inputs` has to be read, see <https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319455152>. I don't think [findInputs](https://github.com/NixOS/nixpkgs/blob/2ebeb02a99aab4fc6813fe401e2d375a5c00bc8a/pkgs/stdenv/generic/setup.sh#L379) is doing any work for nim.

I don't know much about nim in general, but the way I understand it the nim_builder points to all the dependencies' source directories in the `config.nims` and bypasses nimble completely, correct? Before I saw that nitter was packaged I tried to hack around nimble with <https://github.com/schnusch/nimble2nix>.
