From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix build on x86_64-darwin
Date: Mon, 07 Nov 2022 01:58:07 +0000
Message-ID: <199940.c1304983876@nixpkgs.nixlore.dev>
In-Reply-To: <199940@nixpkgs.nixlore.dev>
References: <199940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199940#issuecomment-1304983876
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone check why ofBorg is unhappy?

For Darwin:
```
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
```
It seems unrelated to the PR and more an ofborg issue itself.

For aarch64-linux, just after VM boot, the command pipe is broken, I do not have aarch64 to reproduce, but it could be some regression due to this PR building a corrupted OVMF firmware, we should investigate.
