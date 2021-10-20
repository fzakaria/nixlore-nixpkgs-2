From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Wed, 20 Oct 2021 17:56:19 +0000
Message-ID: <141903.c947904305@nixpkgs.nixlore.dev>
In-Reply-To: <141903@nixpkgs.nixlore.dev>
References: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903#issuecomment-947904305
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin, well, patching `cpp` (changing `1` to the problematic macro's name) could in theory break some programs expecting a boolean (and those programs should really use `__linux` or `__linux__` anyway) but indeed unless this is fixed directly in `cpp` such cross-compilation bugs shall happen each time `cpp` definitions are used to pass Nix paths. This said, I _guess_ this is not often the case, otherwise this bug would have been spotted long ago.
