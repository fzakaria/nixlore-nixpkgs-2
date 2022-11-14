From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Mon, 14 Nov 2022 01:01:25 +0000
Message-ID: <199599.c1312904405@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1312904405
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, you usually have no more than a dozen wrappers and the program is quite short: I don't think this will slow down the build significantly. We could also try to take advantage of the binary cache for the most common wrappers (ping, sudo, etc.), if these are not cached already.

IIUC @7c6f434c's concern from that old PR, it was about being able to add a new wrapper to a system without getting the whole toolchain fetched.

> Note that /run/wrappers is on a tmpfs partition. tmpfs has limited support for extended attributes: the "trusted" namespace is implemented but the attributes can be read by root only.

Thanks, TIL about tmpfs's restriction on xattrs (that `user.*` ones are not permitted). That does make the xattr approach something between "much worse" and "infeasible".
