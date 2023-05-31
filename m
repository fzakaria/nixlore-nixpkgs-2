From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Wed, 31 May 2023 11:37:18 +0000
Message-ID: <229475.c1570026777@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1570026777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relying on flakes for nixpkgs is not something that should happen. Also anything that triggers IFD must be avoided. I think the package-lock.json is in a unique position that it is not read by nix directly, so we can move it to somewhere else. For ``node-packages.json`` that does not work. Also anything requiring a RFC should be avoided as it will delay things for multiple months.

> where each of the packages would get it's own repository with the code-gen script

That would create an insane amount of unmanageable repositories. We can also stuff things into one extra repo with subdirectories for each package. We could work with sparse checkout to only get the subdirectory we really need. I am not sure if that makes things better in the long run.
