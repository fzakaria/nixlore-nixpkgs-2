From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.m3u8: bump and fix build on Hydra (x86_64-darwin)
Date: Fri, 19 Nov 2021 23:03:48 +0000
Message-ID: <146667.c974528398@nixpkgs.nixlore.dev>
In-Reply-To: <146667@nixpkgs.nixlore.dev>
References: <146667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146667#issuecomment-974528398
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I fixing a sporadic error due to an invalid Hydra configuration?

That's possible. It's also possible that something underneath it in the dependency chain changed subtly. This is why hydra build pages show the previous build as well as the git "changes" link. If you really _really_ cared, you could git bisect and between the two listed commits to find the breaking change. In this case I wouldn't advise it because that commit interval covers a staging branch being merged and so the number of changes is huge and half of them probably break a lot of things.

Add to that, darwin isn't the most consistent of build environments and that you wouldn't be able to test with a hydra system to reproduce it...
