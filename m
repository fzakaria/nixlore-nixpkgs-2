From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.4.2 -> 3.0.1
Date: Sun, 08 Nov 2020 09:12:33 +0000
Message-ID: <103092.c723549859@nixpkgs.nixlore.dev>
In-Reply-To: <103092@nixpkgs.nixlore.dev>
References: <103092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103092#issuecomment-723549859
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Nix on Debian. /bin/sh is a symlink to /bin/dash which could cause those failures. I also don't have sandbox enabled anymore.

Your nixpkgs-review outputs across various PRs are very useful :+1: , but they should definitely be done with sandboxing enabled. Otherwise you can get strange errors like this. Also without sandboxing, builds can succeed even if the derivation is incorrect. E.g. the derivation could miss dependencies, but build fine without sandboxing, because system libraries and programs are picked up.
