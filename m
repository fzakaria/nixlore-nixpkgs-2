From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Tue, 14 Jul 2020 17:07:11 +0000
Message-ID: <92791.c658300201@nixpkgs.nixlore.dev>
In-Reply-To: <92791@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#issuecomment-658300201
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the single and multi node tests successfully. This PR looks good to me :+1:


Regarding dropping `0000-fix-SPDK-build-env.patch`:

This only seems to enable ` C_OPT="-mssse3"` somewhere in the SPDK build. I wonder if this isn't already done somewhere else in the build system, depending on the architecture. And it should really be architecture-specific - `-msse3` probably doesn't exist on aarch64, for example.

To me it's even unclear if we enable SPDK at all, at least I couldn't spot it in the build log.

@krav, maybe you can provide some insight?
