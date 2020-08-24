From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Mon, 24 Aug 2020 08:34:07 +0000
Message-ID: <95623.c678989082@nixpkgs.nixlore.dev>
In-Reply-To: <95623@nixpkgs.nixlore.dev>
References: <95623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623#issuecomment-678989082
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However on pkgCross, dependencies for `xml_grep` are missing from the shebang.

> This is because the cross setup hook uses `$targetOffset` instead of `$hostOffset`. I don't know why this was done nor why this PR broke the existing behavior, but changing it to `$hostOffset` fixes the shebang [..]

Tested that `pkgsCross.aarch64-multiplatform.perlPackages.XMLTwig` builds `xml_grep` with correct shebang, and that it executes OK.
