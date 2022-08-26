From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Fri, 26 Aug 2022 06:06:59 +0000
Message-ID: <185723.r1086449140@nixpkgs.nixlore.dev>
In-Reply-To: <185723@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#pullrequestreview-1086449140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe `fetchTarball` isn't suitable for nixpkgs usage like this.  The reason is that it happens during evaluation.  So even `--dry-run` and similar queries will trigger it, but at that point we don't want them to happen.  That's also why OfBorg fails.
