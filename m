From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Tue, 16 Jan 2024 23:25:41 +0000
Message-ID: <255086.c1894680672@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1894680672
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am sorry if that was already answered in some thread, I didn't read all of them but what happens to packages that where before duplicated by name in the list but not by the files they contain?

What do you mean exactly by "the files they contain"? Packages added through the list syntax, end up in the attrset with their drv path as key, so unless they come from the same derivation, they would end up under different keys. If they do come from the same derivation, then their outputs will be combined in the list of outputs to install.

Does that answer your question?
