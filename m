From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 22:49:08 +0000
Message-ID: <172583.c1124362003@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124362003
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the the function only returns one error - and it will give up on the first problem it encounters.

Setting `WRDE_NOCMD` means that something like `"$(pwd)\n"` would fail with `WRDE_CMDSUB` before reaching the newline character. This means we can't really find out if it would return `WRDE_BADCHAR` without also executing the command inside of $().
