From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Tue, 30 May 2023 20:18:55 +0000
Message-ID: <234097.c1569037299@nixpkgs.nixlore.dev>
In-Reply-To: <234097@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#issuecomment-1569037299
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, this one is going to be a tough call: even the github diff view broke:)

1. We probably want the "new functionality" (error messages) and formatting changes to go in separate commits
2. We probably want refactorings the like of `execs = [ "nvvp" ] ++ ...` to be separate from the more mechanical changes, such as sorting function inputs or moving commas
3. The mechanical formatting changes beg for a question: is your formatting stable and determinstic? Which formatter can I use to reproduce it? Why choose that over e.g. `nixpkgs-fmt` (uses the old commas)?
4. Have we got any parallel efforts touching `common.nix`? Because merging will break
