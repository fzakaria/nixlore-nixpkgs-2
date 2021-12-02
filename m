From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 00:23:46 +0000
Message-ID: <148219.c984178557@nixpkgs.nixlore.dev>
In-Reply-To: <148219@nixpkgs.nixlore.dev>
References: <148219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148219#issuecomment-984178557
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically this should be merged into staging-next as per https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md . However, the fact that:
1. it is a very bad vulnerability (overflow from the network straight into function pointers according to the blog post… probably one of the easiest to exploit that could ever happen, though I haven't tried to actually do so),
2. it touches lots of packages, so there's probably lots of ways to exploit this in the wild (ubuntu lists at least evolution and thunderbird as being vulnerable),
3. there are only two functional commits that are not strictly related to the vulnerability between 3.72 and 3.73 (if I can read the web-mercurial interface correctly, I could find only [this one](https://bugzilla.mozilla.org/show_bug.cgi?id=1692132) and [that one](https://bugzilla.mozilla.org/show_bug.cgi?id=1729550)), and
4. it looks to me like staging-next is not actually being under active development (the last staging -> staging-next -> master change appears to have happened on Nov. the 22nd), probably due to 21.11 having all the eyes

makes me think that we should override the staging process and go straight to master so it gets released ASAP, unless someone can say that staging-next will be landed very soon (I wanted to check the current status of staging-next, and I can't find its hydra jobset, but [staging's one](https://hydra.nixos.org/jobset/nixos/staging) appears to be currently quite broken)
