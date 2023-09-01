From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 15:35:00 +0000
Message-ID: <249165.c1702942307@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#issuecomment-1702942307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually no we can't do that, because `lib.filesystem.pathIsDirectory` always treats symlinks as non-directories, even if they link to a directory.

That's the main reason this `pathExists (toString ./path + "/")` hack is necessary.
