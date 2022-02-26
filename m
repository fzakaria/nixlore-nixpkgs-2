From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sat, 26 Feb 2022 23:29:56 +0000
Message-ID: <161925.c1052785187@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1052785187
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After cutting myself on a number of sharp edges here I'm wondering: would the maintainers accept a patch to put a statically-linked (rather than dynamically-linked) patchelf into the bootstrap-tools?  If so I will write one.

I think the unpack-bootstrap-tools.sh prior to this commit worked partly due to luck: it danced around the landmine of patchelf'ing binaries that patchelf itself linked to, mainly by leaving invalid RPATHs in some libraries, but managing to ensure that at least one patchelf-ed library got loaded by each binary (thereby ensuring that the merged RPATH would contain the needed directory).

Maybe a statically linked patchelf would be worth an extra 1.7% increase in the size of bootstrap-files.tar.xz.
