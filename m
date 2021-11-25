From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS BigSur: libresolv: 'dnsinfo.h' file not found
Date: Thu, 25 Nov 2021 17:59:15 +0000
Message-ID: <134292.c979395358@nixpkgs.nixlore.dev>
In-Reply-To: <134292@nixpkgs.nixlore.dev>
References: <134292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134292#issuecomment-979395358
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because `libresolv` depends on `configd`, but the `configd` in the 11.0 SDK that is used on M1 Macs doesn’t include the headers from the Apple open source releases that `libresolv` needs to build. I have a workaround that introduces a `configdHeaders` derivation [here][1], but I’m not sure whether it’s a good approach or not.

According to `nixpkgs-review`, not many packages seem to depend on `libresolv` (two of those are weechat). Should those be fixed to use the system version (less pure) or do packages need updated to add the missing dependency?

[1]: https://github.com/reckenrode/nixpkgs/tree/libresolv-hack/pkgs/os-specific/darwin/apple-source-releases/libresolv
