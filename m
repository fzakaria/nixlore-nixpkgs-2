From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Thu, 04 Nov 2021 15:37:32 +0000
Message-ID: <144197.c961163805@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-961163805
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Right, then I've solved the next issue you would encounter after this :)

Fair enough :slightly_smiling_face: .

> Why does Nixpkgs even use nix-gitignore? Maybe it should be replaced by a solution without IFD like https://github.com/hercules-ci/gitignore.nix or just not use it at all.

@roberth The issue doesn't seem to be the `nix-gitignore` though. If I substitute `nix-gitignore` in `fx-cast` package with a simple `src = args.src`, sure, this eval works, however it gets stuck in another derivation with `error: path '/nix/store/something' is not valid`.

This is why I think this issue is something that changed on `nix 2.4` regarding path validations, but looking at the source code I don't have a clue what it is.

See comment where I posted a diff that I was commenting places that I was receiving path validation issues until I gave up: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958506832
