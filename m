From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Thu, 21 Jul 2022 20:50:07 +0000
Message-ID: <132456.c1191921421@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191921421
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I misunderstood then, probably from reading too hastily :)

I don't know what's up with that (since I haven't used node2nix with a package that writes bins like that), but #145432 definitely seems more like the problem you're having

The cause of the issue here is that node2nix only emits version 1 lockfiles, and npm v8+ tries to rewrite the lockfile from version 1 to version 2 during `install`, which requires more metadata that npm then tries (and fails) to fetch from the internet. The executables issue you found might be related to turning off the `npm install` step, but I'm not sure if it has the same cause (and I haven't dived into that part of the node2nix code really)
