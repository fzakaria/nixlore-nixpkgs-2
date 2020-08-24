From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: test systemd-networkd-ipv6-prefix-delegation broken
Date: Mon, 24 Aug 2020 16:05:23 +0000
Message-ID: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The bug
The test mentioned in the title has been failing to build since #95922, but the underlying issue existed beforehand and was only exposed by a bugfix in iputils.
Last tested on a332da8588aeea4feb9359d23f58d95520899e3c.

### Incorrect behaviour, identical before and after the iputils bump

When the `router` machine attempts to ping `2001:db8::`, it gets replies from itself. Why is completely unclear to me, but the route it obtains for this address looks suspicious to me:

```
# ip r g 2001:db8::
anycast 2001:db8:: from :: dev lo table local proto kernel src 2001:db8::ffff:0:0:5eb6 metric 0 pref medium
```
The source address looks right. The use of anycast and the `lo` device does not.

### The difference

The new failure is due to a bug fix in iputils's `ping`: "discard packets with wrong source address (comply RFC 1122, commit: 5e052ad)" in iputils ([release notes](https://github.com/iputils/iputils/releases/tag/s20200821))

### The solution

I have no idea. I'm not familiar enough with prefix delegation matters to understand why this is happening, nor how to fix it. cc @andir, author of the test.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96188
