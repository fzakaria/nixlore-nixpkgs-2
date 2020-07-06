From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Mon, 06 Jul 2020 11:49:38 +0000
Message-ID: <92229.c654185859@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-654185859
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just notices that all of these references are from `coreutils`, except for `perl` which is only needed by the completion for `ack` (which in turn has `perl` as a runtime dependency, so I guess that should be fine).
Maybe we want to assume people have `coreutils` in their `PATH` when running fish (could also be enforced by the fish module on `nixos`)?

Edit: or **put** `coreutils` into fish's `PATH` by wrapping.
