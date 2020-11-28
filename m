From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 28 Nov 2020 17:17:48 +0000
Message-ID: <103077.c735258359@nixpkgs.nixlore.dev>
In-Reply-To: <103077@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#issuecomment-735258359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg error is not a problem with ofborg. There's a policy that within nixpkgs, all packages should be able to evaluate without using declarations from `aliases.nix` - as that's usually a place where attributes are declared only for backwards compatibility. In your case, you are using `xlibs` which is an alias:

https://github.com/NixOS/nixpkgs/blob/7d75a77954aaa61fa0b2931b354b61cc0aa4a60a/pkgs/top-level/aliases.nix#L683

So, use `xorg`, not `xlibs`.
