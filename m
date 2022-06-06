From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: add default meta.mainProgram
Date: Mon, 06 Jun 2022 20:00:18 +0000
Message-ID: <176398.c1147857888@nixpkgs.nixlore.dev>
In-Reply-To: <176398@nixpkgs.nixlore.dev>
References: <176398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176398#issuecomment-1147857888
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will definitely get `nix run` working by default for a bunch of packages, but I want to check whether this is the right approach.

This change is explicitly setting the `mainProgram` to the incorrect value for many packages, so that others have the right value. I definitely get a little bit of a code smell from this, in that it seems like needing to do this is a symptom of a deeper underlying problem.

I don't have any real experience with `perlPackages`, so I could be missing important consideration, but if I was trying to implement a general fix for this issue, I'd first explore making a change to how Perl packages are packaged so that the `pname` reflects the name of the package (rather then being prefixed with the Perl version). This is how `pythonPackages` does things, `pname` is just the name of the package, and `name` is the packages's name prefixed with the Python version and suffixed with the package's version.
