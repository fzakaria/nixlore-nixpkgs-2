From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Sat, 05 Jun 2021 09:48:46 +0000
Message-ID: <125234.c855214522@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-855214522
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought about this further, and I definitely don't think `netbsdelf` everywhere is the way to go.  That would mean just setting the kernel name in Nixpkgs to `netbsdelf`, and I think that would come back to haunt us, because the executable format is not a property of the kernel -- NetBSD can run both ELF and a.out.  So we wouldn't be able to accurately compare kernels just by comparing their names, which we currently do.  I don't want to have to introduce a whole new complicated layer to determine kernel compatibility.

So that makes me think that the approach in this PR is the way to go -- just accept that this is a somewhat ugly special case.
