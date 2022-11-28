From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 05:00:57 +0000
Message-ID: <201859.c1328540951@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328540951
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I looked at whether it's tractable for resholve to use `python27.overrideAttrs` in a way that wouldn't leave this ~hanging out where it's easy to find, but it doesn't look like it's that easy. 

The `pythonOn*For*` attrs in the passthru ([source](https://github.com/NixOS/nixpkgs/blob/f0dd708767a38646c4234189af8ed876fc755b01/pkgs/development/interpreters/python/cpython/2.7/default.nix#L71-L75)) seem to effectively require the overridden python to also be exposed in `all-packages.nix`.

I also tried exposing a `python27` attr through resholve's passthru, but setting `pythonAttr = "resholve.python27"` didn't work.
