From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Fri, 06 Jan 2023 20:43:25 +0000
Message-ID: <209371.c1374110605@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1374110605
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure this is the best way to do this. Perhaps a bash alias in stdenv might be more appropriate? OTOH This also applies to non-bash use-cases.

aliases won't be enough. see https://github.com/NixOS/nixpkgs/issues/86348

this is just converting the setup hook which uses a deprecated value to a more resilient wrapper

even upstream recommends a wrapper https://www.gnu.org/software/gzip/manual/html_node/Environment.html


> You can use an alias or script instead. For example, if gzip is in the directory ‘/usr/bin’ you can prepend $HOME/bin to your PATH and create an executable script $HOME/bin/gzip containing the following:
```
#! /bin/sh
export PATH=/usr/bin
exec gzip -9 "$@"
```
