From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.7p2 -> 1.9.8
Date: Wed, 15 Sep 2021 13:15:33 +0000
Message-ID: <138007.c920008600@nixpkgs.nixlore.dev>
In-Reply-To: <138007@nixpkgs.nixlore.dev>
References: <138007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138007#issuecomment-920008600
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are unfortunately a few issues with 1.9.8 at this point. I've tried it in https://github.com/NixOS/nixpkgs/pull/137714 and hit the following problems:

- Build now requires a host compiler (easily fixed, see the depsBuildBuild change). Only shows up on aarch64 (and presumably other non-amd64 arch).
- The NixOS test becomes flaky on both amd64 and arm64, not debugged yet.
- Major: there's a regression in a code path being used by `morph` which I found by using 1.9.8 on my machine. It's now fixed at head, see https://bugzilla.sudo.ws/show_bug.cgi?id=993 . Probably needs to be backported, or we can wait for the next patch release.
