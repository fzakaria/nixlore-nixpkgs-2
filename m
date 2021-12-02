From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Thu, 02 Dec 2021 13:46:07 +0000
Message-ID: <122420.c984641666@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-984641666
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks @protosam! I need to do a little more background review on how `xattrs` are implemented in QEMU and specifically what differs on Mac (though at this point my computer is fully APFS so I've only got that file system to test) before I make further changes. At the moment it looks like [this commit](https://lists.gnu.org/archive/html/qemu-devel/2021-11/msg05010.html) will need a substantial rewrite to stay out of `9p.c`, and I'm not yet sure how much of the `xattr` commits will need modifications to both pass the tests and address the behaviors mentioned above.
