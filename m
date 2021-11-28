From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sun, 28 Nov 2021 01:34:57 +0000
Message-ID: <144779.c980819532@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-980819532
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cherry-picked these commits on top of nixpkgs, but cross-compiling e.g. iputils fails:
> 
> `nix build -f default.nix pkgsCross.aarch64-multiplatform.iputils`

@Mindavi  Strange, I was able to build the same cross-compile of iputils on my meson-0.60 branch.

Given that the error show in the log you posted mentions an issue executing ldconfig:

` OSError: [Errno 8] Exec format error: 'ldconfig'`

I think the issue is the build host used does not have the `boot.binfmt.emulatedSystems` setting configured. In my case I have it set to contain "aarch64-linux". I would assume is required for cross compiling packages. Was it possible to cross-compile packages without configuring binfmt prior to this meson update?
