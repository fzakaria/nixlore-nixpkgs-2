From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Mon, 07 Aug 2023 07:25:44 +0000
Message-ID: <244400.c1667330430@nixpkgs.nixlore.dev>
In-Reply-To: <244400@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1667330430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This invocation if `mktemp` creates the file in the current directory, which is bad practice.  We should add `"--tmpdir=$TMPDIR"` or make the template absolute.

_I noticed because one package did `cd $src` during installing, which is a read-only path..._
