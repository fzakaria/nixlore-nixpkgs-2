From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Sun, 25 Jun 2023 19:10:22 +0000
Message-ID: <238773.c1606223321@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1606223321
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the solution for the problem which was kindly provided by @figsoda on matrix, works with my local build. The solution was to set this `export HOME=$(mktemp -d)` in the post install phase which fixes this error `cannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission denied@nix { "action": "setPhase", "phase": "fixupPhase" }` and now the completions get created correctly. I can merge the PR once you verify that completions work for you now as well and ci runs through.
