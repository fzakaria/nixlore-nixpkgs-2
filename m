From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Mon, 28 Dec 2020 16:38:30 +0000
Message-ID: <107556.c751779043@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751779043
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I can't seamlessly workaround needing `.git` in this case.  Given I need the commit hash for a given tag.  My options are, near as I can tell:

1. Manually upload the code to one of my personal websites or to my fork of the project for every release of the main code (Not easily verifiable that I haven't changed anything, extra steps in updating, I'm now a major point of failure)
2. Patch the CMake to not check with git, and provide the revision manually via a nix variable for every update (brittle, and I doubt the author would be happy about that, considering that he's going out of his way to ensure that the code that contributes to the project is not changed in someway).
3. Just use leaveDotGit.
