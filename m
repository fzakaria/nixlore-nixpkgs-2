From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Sun, 14 Feb 2021 09:58:48 +0000
Message-ID: <110442.c778754806@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-778754806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> propose following Debians model of extended version numbers and using a format along the lines of `0.5.4+nix.20200108` with `0.0.0+nix.20200108` being used for packages without upstream releases.

That would require manually reviewing hundreds of packages and researching if they have a release at all and after which version number we are currently.

I don't think that is feasible. We only have the date right now and we can shuffle that together with the package name and unstable or any other string how we want. Changing pname when fetching unstable versions is not an option because pname is used in thousands of places to refer to the package name. This leaves us with two options: unstable or any other string before or after the date in the version number. Either way needs a fix in the builtin to fully function if I remember correctly.
