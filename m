From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.gnu64.bash` fails to build on `x86_64-linux`
Date: Thu, 02 Nov 2023 10:23:58 +0000
Message-ID: <243164.c1790458102@nixpkgs.nixlore.dev>
In-Reply-To: <243164@nixpkgs.nixlore.dev>
References: <243164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243164#issuecomment-1790458102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix came from

- https://github.com/NixOS/nixpkgs/pull/237512

Unfortunately that PR caused other problems; we're no longer able to use `lib.warn` to deprecate *anything* in the platform objects, like e.g.

- https://github.com/NixOS/nixpkgs/pull/264297

The fix-for-the-fix is in

- https://github.com/NixOS/nixpkgs/pull/238331
