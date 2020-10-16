From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 16 Oct 2020 12:29:51 +0000
Message-ID: <93327.c710015814@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-710015814
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info and support @rsynnest.

And as an update for the issue on hand. I think I do have the pieces to build a search tool, but currently not the time to build a finished product.

For others interested the pseudo code would be something like:
- git clone nixpkgs
- use git to list every commit
`git log --format="%H" | cat`
- use this command to list all packages + versions for a particular commit
`nix-env -f nixpkgs=https://github.com/NixOS/nixpkgs/archive/${COMMIT_HASH}.tar.gz -q --attr-path --available`
- iterate through all commits

Ideally the `--json --meta` would be used in that nix-env command but it fails on mac with 
```
error: assertion (stdenv).isLinux failed at /nix/store/x0q87hvyab6431g84iswgr92qz5wngaw-nixpkgs-20.09pre240426.f9567594d5a/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:61:1
```

That part is easy, (slow and huge, but easy). I made a node.js script [here](https://github.com/jeff-hykin/nix-version/blob/master/build.js) that works.

The harder part will be the github action hook and creating a central place to search this information from.
