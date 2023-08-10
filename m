From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Thu, 10 Aug 2023 01:15:08 +0000
Message-ID: <243390.r1570842887@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#pullrequestreview-1570842887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should do this for the purpose of use in NixOS modules. There's good reasons to not do this conversion in Nix if it can be avoided:
- It would increase evaluation time, which is already [too slow](https://github.com/NixOS/nixpkgs/issues/57477)
- It requires a bunch of Nix code, with tests and documentation, all of which aren't very good to do in Nix
- It requires maintenance, which Nixpkgs is generally fairly poor at

If the build-time closure of the `generate` functions in `pkgs.formats` is too large, we can always switch it out with a conversion tool that has a smaller footprint, it's really quite flexible.
