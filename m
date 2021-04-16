From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: binary copied to /nix/store and to /bin
Date: Fri, 16 Apr 2021 19:17:56 +0000
Message-ID: <119597.c821510466@nixpkgs.nixlore.dev>
In-Reply-To: <119597@nixpkgs.nixlore.dev>
References: <119597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119597#issuecomment-821510466
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the nix operations were not executed as part of a docker image, they were executed on a typical setup outside Docker. However, nix was used to create a docker image (via the nix `dockerTools`), and the resulting image contains the duplicate copies of `pandoc`, as seen by the `dive` screenshot in my first message. [This comment](https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755246646) mentions the following behaviour of `dockerTools.buildImage`:

> The `contents` parameter is hugely misleading and should be renamed to something like copyToRoot.

Initially I thought that the duplicate pandoc occurred even when installing it in a nix-shell, due to the fact that my environment had a /bin/pandoc that came from somewhere else. However, that was a red herring.
