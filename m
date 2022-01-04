From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 22:09:24 +0000
Message-ID: <153386.c1005207363@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005207363
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative at the Nix level would be some mechanism similar to `--check`. When you build a FOD that hasn't been built before, but whose expected output already exists, build/substitute that particular derivation anyway, and throw an error if the hash mismatches. Then record in the Nix DB that this FOD builds and successfully matches the expected output hash so that we don't have to try it again in the future. This way we keep the identical output paths for differing fetch FODs, we still get to cache successful FODs so they don't have to be redone every time, and users can simply update `rev` and get the appropriate hash mismatch error after forgetting to update the FOD hash.
