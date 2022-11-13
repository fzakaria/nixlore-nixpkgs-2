From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a new package to nodePackages takes hours (node2nix is slow)
Date: Sun, 13 Nov 2022 02:21:13 +0000
Message-ID: <198651.c1312620584@nixpkgs.nixlore.dev>
In-Reply-To: <198651@nixpkgs.nixlore.dev>
References: <198651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198651#issuecomment-1312620584
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using `--max-jobs 100` when running any nix commands that fetch node modules. It's very effective at speeding up npm dependency builds, but it's definitely not ideal, since it's not suitable for a system-wide default, and you probably want it set for any use of node2nix/yarn2nix.

I would love to see a better solution. Perhaps a `fetchNodePackages` helper which takes a list of package entries and generates an intermediate derivation by bulk-downloading them? I could see this being very inefficient though unless it can also check which packages are already cached and symlink those in directly. Otherwise adding a single dependency to a large project would cause a re-download of all dependencies, blowing out network bandwidth & nix store size.

EDIT: apologies, I just tried running the script and I see you're referring to the fetching done by node2nix's JS code. This should probably be filed in the node2nix repository, where [it's already been discussed](https://github.com/svanderburg/node2nix/issues/181), albeit with a less-than-satisfactory outcome. Though it looks like a [rearchitecture of node2nix](https://github.com/svanderburg/node2nix/issues/264) is being worked on that may improve things!
