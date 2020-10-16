From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Fri, 16 Oct 2020 11:55:09 +0000
Message-ID: <100450.c710000541@nixpkgs.nixlore.dev>
In-Reply-To: <100450@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#issuecomment-710000541
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I patched cmake files to fix include directories (with install interface) and correctly install headers.

There's still a small issue that we need to nuke reference to include directory of `tg_owt`, because there is `__FILE__` in headers expanding to `include` directory of tg_owt store path and going to .rodata of the executable.
