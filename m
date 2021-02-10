From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Wed, 10 Feb 2021 07:29:41 +0000
Message-ID: <93832.c776505991@nixpkgs.nixlore.dev>
In-Reply-To: <93832@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#issuecomment-776505991
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In rustup we solved this by having a patchelf patch that would be applied to downloaded binaries. However I assume this is not possible here since idea is not built from source. One shameless self-plug would be https://github.com/Mic92/nix-ld as a bandaid. LD_LIBRARY_PATH might work to, it just could be problematic if your development environment uses a libc different than the jetbrains IDE beeing used and it might also affect programs started as a subprocess i.e. in the integrated terminal in a negative way.
