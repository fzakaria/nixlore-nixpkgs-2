From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: remove qt for x86_64-darwin due to build issues with qt
Date: Tue, 11 Jan 2022 15:09:42 +0000
Message-ID: <153113.c1010057053@nixpkgs.nixlore.dev>
In-Reply-To: <153113@nixpkgs.nixlore.dev>
References: <153113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153113#issuecomment-1010057053
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO whoever figured this include was fine to put in the standard library, figured wrong. I haven't come up with a better fix than renaming the `version` files until upstream does so.

What if we patch the libc++ itself to use full paths in the include directives? There are a few locations like
```
sed -ne '37p' /nix/store/bb0bgspj580fghgzv9d9zvk5k9nn98d3-libcxx-11.1.0-dev/include/c++/v1/cstddef
#include <version>
```
