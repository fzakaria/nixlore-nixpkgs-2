From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 5.4 -> 5.13
Date: Thu, 19 Aug 2021 19:33:37 +0000
Message-ID: <134733.c902185085@nixpkgs.nixlore.dev>
In-Reply-To: <134733@nixpkgs.nixlore.dev>
References: <134733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134733#issuecomment-902185085
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's 683 rebuilds for this PR according to the bot just above, so on the lower end of 501+.

I've done basic testing of the ethtool CLI with this change, on both aarch64 and amd64. `ethtool -K` still works, `ethtool -m` still successfully reads my SFP28 modules info over i2c. Happy to run some more test cases if my hardware/drivers support it. This is also a version that's shipped in most bleeding-edge distros at this point (Arch, Gentoo, etc.), NixOS is very much the exception in shipping an antique version. r-ryantm didn't pick up new version updates because of the new pkg-config + libmln requirement.
