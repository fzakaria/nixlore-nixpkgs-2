From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Thu, 21 Aug 2025 05:12:27 +0000
Message-ID: <208951.c3209024598@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3209024598
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don’t use the `mmap` path in our build of ld64. It’s normally disabled on Apple Silicon (even Intel binaries running under Rosetta 2), but we disable it on both to match behavior between them. Ignoring that this is from an older version, and the implementation has changed, this path would never be hit.
