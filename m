From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GZDoom 4.3.3 -> 4.4.2
Date: Wed, 17 Jun 2020 21:50:35 +0000
Message-ID: <90690.c645644116@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690#issuecomment-645644116
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah. That's because `nix-prefetch-url` only hashes the resulting tarball, whereas `fetchFromGitHub` will extract it and then hash it. To get the proper hash, you should use `nix-prefetch-url --unpack https://github.com/coelckers/gzdoom/archive/g4.4.2.tar.gz` (`--unpack` is key).
