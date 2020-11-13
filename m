From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 05:50:42 +0000
Message-ID: <103575.c726537147@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726537147
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will not work, because the version can change without the hash.

But it could be made to work by comparing at build time (in an early phase of `makeLinuxHeaders`) the version of the tarball actually fetched with the one statically known?

This way the build of the headers would fail, if the version attribute and the hash of the sources diverge, so when someone updates the branch of the latest kernel, and forgets to update the hash here, they will hopefully notice, because the build fails.
