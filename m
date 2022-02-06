From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 06 Feb 2022 19:28:48 +0000
Message-ID: <122420.c1030897986@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1030897986
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor adjustment due to:
```
../hw/9pfs/9p-proxy.c:717:26: warning: result of comparison of unsigned expression < 0 is always false [-Wtautological-unsigned-zero-compare]
    if (entry->d_seekoff < 0) {
        ~~~~~~~~~~~~~~~~ ^ ~
1 warning generated.
```
Since d_seekoff is unsigned, I'm putting the telldir in its own int, which can then be compared to see if it's less than zero.

Otherwise, I integrated the changes between your patch and mine to get it to pass, fixed the remaining `_sec` and `_nsec` issue that was outstanding, and pushed the latest branch. Tests pass and I'll submit as v4 later today!
