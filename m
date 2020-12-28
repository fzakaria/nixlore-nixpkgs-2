From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Mon, 28 Dec 2020 18:03:39 +0000
Message-ID: <107556.c751811221@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751811221
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for background, the package in question is [katago](https://github.com/NixOS/nixpkgs/blob/197ddbced2ae72efbef0f5f8838a7ad3fbd986eb/pkgs/games/katago/default.nix).  Recently, katago has begun allowing users to contribute training games to the project, so as to develop stronger and more robust go AI.  One of the checks that they implement, as a sanity check to ensure you're not accidentally or intentionally sending bad training data, is they check your git revision at compile time and compile the hash and whether or not the tree is marked as dirty into the client.

They've had an option to [compile without the git revision](https://github.com/NixOS/nixpkgs/blob/197ddbced2ae72efbef0f5f8838a7ad3fbd986eb/pkgs/games/katago/default.nix#L77) since before I initially packaged katago for nix, and I've been using that option up until now for all builds.  However, if you want to contribute to training, this is not an option because of the server side check.

I've actually already implemented both options 2 and 3.  (I implemented 2 before I knew that leaveDotGit existed.)  So either way is OK by me.  I've had 2 people tell me leaveDotGit was ok in this case, and 2 people tell me it's a horrible idea, and I'm sure this will be re-litigated whenever katago releases v1.7.1 and I make a PR.
