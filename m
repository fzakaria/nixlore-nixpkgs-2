From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aws-sdk-cpp` build failure on x86_64-linux as of `3fedfb5f`
Date: Tue, 19 Apr 2022 04:08:06 +0000
Message-ID: <169247.c1101972605@nixpkgs.nixlore.dev>
In-Reply-To: <169247@nixpkgs.nixlore.dev>
References: <169247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169247#issuecomment-1101972605
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to bisect this down to
```
52f8cf58a4504e5e219faebffa51033e400e3aec is the first bad commit
commit 52f8cf58a4504e5e219faebffa51033e400e3aec
Author: Fabián Heredia Montiel <fabianhjr@protonmail.com>
Date:   Thu Mar 24 11:28:35 2022 -0600

    linux.stdenv: gcc_10 → gcc_11

 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)
```
@fabianhjr would you mind taking a look?
