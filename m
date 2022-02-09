From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe: extend to Darwin platform
Date: Wed, 09 Feb 2022 11:32:53 +0000
Message-ID: <158727.c1033663662@nixpkgs.nixlore.dev>
In-Reply-To: <158727@nixpkgs.nixlore.dev>
References: <158727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158727#issuecomment-1033663662
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes with `nix-shell -p` you're trying to install or build `pwsafe` from the current unstable channel.
But there is several point with the current package definition that makes it nok for Darwin:
* `wxGTK30` is not working on Darwin, `wxmac` must be used instead
* it needs Darwin-specific frameworks like Carbon, etc...

This PR is trying to address those 2 points.
Currently failing on ofBorg builders, it seems there is a problem with upstream CMake rules.
