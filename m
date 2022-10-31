From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Mon, 31 Oct 2022 19:30:58 +0000
Message-ID: <198161.c1297571129@nixpkgs.nixlore.dev>
In-Reply-To: <198161@nixpkgs.nixlore.dev>
References: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161#issuecomment-1297571129
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd hold back on any PRs because the gdal PR we're getting ready to merge #179406 makes a lot of changes, and I have a feeling afterwards we may be able to enable the java bindings with the simple addition of a cmake flag or two.

We can certainly add a `javaSupport`-style flag, the only issue with these is if there isn't a package that hydra builds that enables this flag it's liable to get broken as our tests won't exercise it. We could in theory add a `gdalWithJava` just for this purpose but we obviously can't do that for every possible option a package has.
