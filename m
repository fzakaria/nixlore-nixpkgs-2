From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Sat, 04 Feb 2023 03:15:33 +0000
Message-ID: <214440.c1416645454@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1416645454
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to make a custom build step for Zig, used internally within Nixpkgs?

Example:
Adding `zig` to `nativeBuildInputs` will add `zig build -Dtarget=<whatever> ${zigFlags} --prefix $out` or similar to the build step.

Relevant feature that the hypothetical build step can support https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1416592467:
>I think a better way would be accessing the desired target architecture, operating system along with minimum/maximum OS version, and ABI, along with potentially the glibc version, from nix, and then specifying these via the standard `-Dtarget` option.
