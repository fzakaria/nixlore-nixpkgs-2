From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github-desktop broken since update to NixOS 23.05 due to dependency on openssl-1.1.1u
Date: Mon, 19 Jun 2023 16:43:03 +0000
Message-ID: <237944.c1597476888@nixpkgs.nixlore.dev>
In-Reply-To: <237944@nixpkgs.nixlore.dev>
References: <237944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237944#issuecomment-1597476888
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I did a little digging since nothing appears to be happening here. I found this issue on the Linux Github Desktop Github - yeah this one: https://github.com/shiftkey/desktop/issues/809

It appears we are not the only people which had openssl issues. Arch Linux did too. If I am not mistaken, the issue behind all this in the fact that the current `github-desktop` app is based on Electron 22, which in turn is based on nodejs 16.17.1. Nodejs got openssl 3 support only in version 17 and onward.

Workaround might be to pass some special flags to nodejs when building from source as indicated in the issue above.

Problem is, our nix derivation is based on the `*.deb` release, and hence not built from source directly.
