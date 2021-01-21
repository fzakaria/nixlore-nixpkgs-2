From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix extensions when using a musl toolchain
Date: Thu, 21 Jan 2021 23:12:26 +0000
Message-ID: <110293.c765000705@nixpkgs.nixlore.dev>
In-Reply-To: <110293@nixpkgs.nixlore.dev>
References: <110293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110293#issuecomment-765000705
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli yea- try `nix-build -A pkgsMusl.python39Packages.bootstrapped-pip` - before and after should give you a clear look at what's going on.

It's kind of explained in the file itself, but above the section where this change is made there's a link to cpython's configure scripts, and you can see there that it will never detect musl because it's choosing from enumerated options of which musl is not one. musl showing up in the first place as part of the triple in sysconfigdata is purely an artifact of how we're dealing with cross-compilation- python itself will never use that string.
