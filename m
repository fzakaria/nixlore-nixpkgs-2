From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix segfault in getpwuid when stat fails
Date: Sat, 09 Apr 2022 07:29:35 +0000
Message-ID: <167932.c1093774440@nixpkgs.nixlore.dev>
In-Reply-To: <167932@nixpkgs.nixlore.dev>
References: <167932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167932#issuecomment-1093774440
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've done some GDB-fueled digging, and I _think_ what's happening here is:

- Firefox sandboxes the content process hard enough that it can't access some NSS database files
- NSS fails to initialize correctly and leaves a null pointer in some global static
- something later attempts to read from said static and crashes

Upstream seems to agree as well: https://bugzilla.mozilla.org/show_bug.cgi?id=1763848

I am not at all a glibc expert, but the patch does look reasonable, and it was discussed on the glibc mailing list with no major objections to the logic itself, so LGTM.
