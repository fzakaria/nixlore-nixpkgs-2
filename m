From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Sun, 14 Feb 2021 09:41:29 +0000
Message-ID: <110442.c778752990@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-778752990
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I absolutely agree with @peterhoeg but propose following Debians model of extended version numbers and using a format along the lines of `0.5.4+nix.20200108` with `0.0.0+nix.20200108` being used for packages without upstream releases.

I think it would be very unfortunate if the notion of package name and version differs between Nix and Nixpkgs. It is already difficult enough to understand how things interact in the Nix ecosystem and moving away from

    getName = s: (builtins.parseDrvName s).name
    getVersion = s: (builtins.parseDrvName s).version

is simply confounding when the documentation for `builtins.parseDrvName` says

> Split the string s into a package name and version.

Edit: I would be willing to participate in, but not drive, an RFC for a change in this direction since it's been a pain point for many years.
