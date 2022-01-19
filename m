From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.23.0 -> 0.24.0
Date: Wed, 19 Jan 2022 23:17:23 +0000
Message-ID: <155080.c1016958733@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080#issuecomment-1016958733
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Adding @vcunat to Ccs as he took part of upstream release discussion)

So upstream will release 0.7 "in a few weeks", I see three ways forward:
 - least work would be to just wait for it, update libbpf and bcc and deal with any package that might no longer work as usual (there's no API removal, just deprecation warnings that I can see, so should be OK)
 - update libbpf now with a pre-0.7 version from git; since I didn't see API breakage it should work but we're taking a bit more risks, and I can't test everything (e.g. dpdk)
 - add a new libbpf_git package just for bcc/bpftrace for now, and remove it again when release is made. When libbpf 1.0 is released the deprecated functions will be removed (from the release plans issue 0.7 and possibly 0.8 will mostly be compatible leaving time for users to use new APIs), so we might need to split libbpf users at this point.

Looking at the bcc release notes for 0.24: https://github.com/iovisor/bcc/releases the main takeaway seems to be linux 5.16 support, we're still at 5.10 for default kernel so it might be OK to wait a bit?
Happy to go with anything, what do you think?
