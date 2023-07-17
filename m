From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Mon, 17 Jul 2023 16:00:02 +0000
Message-ID: <240543.c1638431777@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1638431777
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay @Guekka , I created a PR on your PR, mostly because I lack the confidence in editing nix stuff. Please correct it as you see fit :)

Those changes allow manifest mode to work, and should fix the error you're seeing where it cannot find `.vcpkg-root` and make packages installable from the command line too.

Basically, instead of creating a different root for every vcpkg version, it only creates one. I plan to push PRs on vcpkg-tool repository to add the argument to make vcpkg to pick triplets from the installation root, and another one to set the path of the lock file. With those two PRs, we'll be able to set the vcpkg root to be the nix store install root.
