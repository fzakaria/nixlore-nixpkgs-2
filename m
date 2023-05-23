From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 10:00:27 +0000
Message-ID: <222354.c1558956317@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558956317
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy Just a thought, is it possible for NixOS to return the _actual_ mod time in the stat syscall? That way the FS can have its mod time at 0 as needed for the hashing, but then at runtime the syscall can return the true value?

Nix has a serialization format, .nar, that deliberately doesn't record a mtime field to better support binary-reproducible builds (which it does quite well; the NixOS install CD has been byte-for-byte-reproducible for years now). Every build output gets coerced to that format for hashing, content coming back from a binary cache is in that format -- so the mtimes deliberately don't exist.
