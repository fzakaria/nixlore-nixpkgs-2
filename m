From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sat, 25 Dec 2021 00:25:37 +0000
Message-ID: <94032.c1000951212@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1000951212
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s-ol Here is an example init PR for a new application/package - [func init](https://github.com/NixOS/nixpkgs/pull/130069)

I recommend taking a look at the files changed as that covers the basic requirements. Make sure you add the package into the `nixpkgs/pkgs/top-level/all-packages.nix` in alphabetical order and place the `default.nix` in `nixpkgs/pkgs/applications/video`.. Not sure what we would call the pkgs directory. Probably just `davinci-resolve` but thats up to you.

In your PR I would recommend giving credit to those that posted most the code here ( e.g. tfmoraes ) and including a link to this issue so to connect it to the PR for visibility. 

Highly recommend reviewing the [Contributing Guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Lastly, this [`meta`](https://github.com/nixos/nixpkgs/blob/621fa8b65ac573f9c0a6fbbecaabf39e183265ab/pkgs/development/tools/azure-functions-core-tools/default.nix#L67-L73) block is required as you will see in the contributing guide. 
You will need to add yourself to the [`maintainers`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) list since you haven't maintained a package yet. Same deal as the `all-packages.nix`, alphabetical order and instructions can be found commented out at the top of the file.

To test building the application in your PR you would simply go to the root of the repository and run `nix-build -A $package_name`. `$package_name` should align with whatever you call it in `all-packages.nix`

Feel free to correct anything I missed @davidak 

Edit: Also, if you just want to do this to test on a AMD GPU then ignore the maintainer/meta block instructions I added. I made the assumption you were asking how to contribute but then I realized you might have just been asking for instructions on how to build the package locally..
