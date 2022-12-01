From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Thu, 01 Dec 2022 08:20:43 +0000
Message-ID: <194634.c1333385053@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1333385053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should drop bumping the default from this PR.  That means much easier merge, directly to master, without needing to care for all possible regressions.  EDIT: adding 15 also seems worth backporting to nixpkgs 22.11, but certainly not the default.

And bump the default separately later.  I'd even say that bumping llvm default is worth a separate jobset; ping me to create that when you want it.

Also note that there were multiple changes to llvm 14 expressions (some even in `staging-next..staging` right now) and they probably should be included in 15 as well.  It feels like the copying workflow might be more trouble than worth in the past few years, but...
