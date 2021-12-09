From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Thu, 09 Dec 2021 19:43:27 +0000
Message-ID: <131271.c990176348@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#issuecomment-990176348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin The only thing that prevents me from merging this is that there's an overhead to it.

I measured it again, and it turns out to be about an 1.8% increase in evaluation time for `nix-env -qa --file .` for a sample size of 15 (takes about 2 minutes each). Here's a graph:
![plot](https://user-images.githubusercontent.com/20525370/145464195-5895ab8f-857a-45d2-994e-712088c47dec.png)

| | old | new |
| --- | --- | --- |
| commit | parent of https://github.com/NixOS/nixpkgs/pull/131271/commits/b229fbc6770128607717acbb53617c557d9dd993 | https://github.com/NixOS/nixpkgs/pull/131271/commits/b229fbc6770128607717acbb53617c557d9dd993 |
| mean | 7.17s | 7.30s |
| std err | 0.013s | 0.013s |

Considering this, I'm not sure if this is worth it. 1.8% is not a lot, but it adds up.
