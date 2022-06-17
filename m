From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Fri, 17 Jun 2022 12:39:15 +0000
Message-ID: <163489.c1158831217@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1158831217
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Jun 16, 2022 at 02:26:07PM -0700, tobim wrote:
> I blame python's build scaffold for that, it fails recognize that it should to link against `libgcc_s` and `libgcc_eh` if they exist. They don't in `pkgsStatic` land, so we don't have to add the override there.

This can't be the whole story, because if I comment out the Musl line,
pkgsMusl.python3Minimal still builds despite the presence of libgcc_eh
in that case.
