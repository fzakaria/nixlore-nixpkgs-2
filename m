From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 20 Apr 2021 20:21:13 +0000
Message-ID: <117881.c823574931@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-823574931
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if you do add `curl`, it will fail in the sandbox as networking is disabled. What is necessary is something along the lines of how the “old” `1.0.nix` script worked, which fetched each tarball at the top of the expression – but only do this for libosxunwind and only on macOS of course. I could have this done in a matter of minutes, but not being able to debug on macOS is a pain.

Idk why but adding `curl` to `nativeBuildInputs` seems to work fine.

Here's the next build failure... something about flisp but it's not clear what: https://gist.github.com/samuela/42d6409fc8f678dbb598073da647ff80

> Not sure what the greater Nixpkgs community would feel about this. Although my intuition says that both the v1.0.x and v1.5.x expressions are most likely broken and not passing their test suite and only got through due to tests being disable, that does not really automatically mean that we can push something through that we know for a fact will break macOS and aarch64. A can of worms has been opened, so there may still be some time before we see a merge – sadly. 

At least as of nixos-20.09, all of the julia packages are marked broken, and prob for good reason. So I don't really see any issue in pushing fixes to the linux build in nixpkgs-unstable, and then fixing macOS in a separate PR, but I'm not a maintainer so ultimately it's their prerogative. Also I anticipate that the macOS builds shouldn't be too much different from linux, so the hard stuff is hopefully behind us.
