From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slop: fix build
Date: Wed, 15 Feb 2023 14:01:38 +0000
Message-ID: <216371.c1431417241@nixpkgs.nixlore.dev>
In-Reply-To: <216371@nixpkgs.nixlore.dev>
References: <216371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216371#issuecomment-1431417241
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj Do you happen to know what caused this to regress off the top of your head, as it [regressed very recently](https://hydra.nixos.org/job/nixpkgs/trunk/slop.x86_64-linux)? No changes to our GLEW package stick out, and there's been no changes to slop other than this one.
>
> If not, I can bisect, but was just hoping you'd know :)

Seems:
```
809f21a32f3f92c349be781f75c6459dd29902c3 is the first bad commit
commit 809f21a32f3f92c349be781f75c6459dd29902c3
Author: Anderson Torres <torres.anderson.85@protonmail.com>
Date:   Sat Jan 21 12:38:35 2023 -0300

    cmake: 3.24.3 -> 3.25.1

 .../cmake/002-application-services.diff            | 36 ++++++++++------------
 .../tools/build-managers/cmake/default.nix         |  4 +--
 2 files changed, 18 insertions(+), 22 deletions(-)
```
