From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 16 May 2022 21:15:45 +0000
Message-ID: <172413.c1128144800@nixpkgs.nixlore.dev>
In-Reply-To: <172413@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#issuecomment-1128144800
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zakame, the additions of `meta.mainProgram` definitions were done using a [script](https://github.com/malob/nixpkgs-mainProgram-maintenance) I created to identify packages in `nixpkgs` that provide a single executable in `bin/` where the name of that executable differs from the package's `name` or `pname`, and then automatically insert the `meta.mainProgram` definition for those packages. 

I used the script to generate the changes in this PR, then I manually reviewed the changes focusing on cases where the executable's name in the added `meta.mainProgram` was surprising to me given the package's name or description. For those cases I researched the executables more, and removed the `meta.mainProgram` definitions if it really didn't make any sense to me for them to be blessed as the `mainProgram` (as well as added them to a [list](https://github.com/malob/nixpkgs-mainProgram-maintenance/blob/2de9014d590133c3793431a77c0760f9599494c0/lib/package-names.nix#L14-L20) of packages to exclude in the future). While reviewing the changes I also did a little cleanup as mentioned in the PR's description, and I did spot check a few of the new `meta.mainProgram` definitions by running `nix run`.

Just mentioning all that in case you were concerned that I performed all these edits manually, which would be a lot more error prone. 

My goal, in creating this script, and using it to generate this PR (and past PRs, e.g., #172949, which collectively have added `meta.mainProgram` definitions to a few hundred packages now), is to get `nix run` working with as many packages as possible in `nixpkgs`. It's definitely possible that this process could result in a few erroneous additions of `meta.mainProgram` definitions. However, given that the cost of such errors is very minor (e.g., `nix run` failing to find an executable that matches what was defined for the packages `mainProgram`), and that manually running `nix run` for each package (168 packages for this PR) is very time consuming, I don't think the tradeoff is worth it.
