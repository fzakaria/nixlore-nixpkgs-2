From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Tue, 22 Aug 2023 19:44:33 +0000
Message-ID: <248777.c1688824887@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1688824887
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the authors intention here is to extend interpreters library path. This is not covered by nix-ld yet. Let's take for example installing a native python extension with pip that needs an additional native library. Just now one can set LD_LIBRARY_PATH to fix this but than this LD_LIBRARY_PATH is also picked up by other applications where it overrides the RPATH of our programs. This can lead to crashes if incompatible libraries are loaded (i.e. library compiled against different glibc versions). I haven't checked yet the implications of NIX_LD_SO_CACHE, but some environment variable that has lower priority than the RPATH of the binary would be great.

That's what the linked PR https://github.com/NixOS/nixpkgs/pull/248547 offers I believe.
