From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: resolve/uniq symlinks before stripping
Date: Mon, 31 Jul 2023 07:38:59 +0000
Message-ID: <246164.c1657837018@nixpkgs.nixlore.dev>
In-Reply-To: <246164@nixpkgs.nixlore.dev>
References: <246164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246164#issuecomment-1657837018
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good shout!

This makes me wonder though if we should also filter to avoid even trying to strip files outside the outputs of the current derivation -- currently, if we have a symlink pointing to another store path, stripping it will be attempted but of course fail because it's read-only.
