From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfan: fails to build: setoper.h: No such file or directory
Date: Thu, 15 Oct 2020 21:28:42 +0000
Message-ID: <100622.c709600650@nixpkgs.nixlore.dev>
In-Reply-To: <100622@nixpkgs.nixlore.dev>
References: <100622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100622#issuecomment-709600650
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cddlib put its .h file in <hash>-cddlib-0.94l/include/cddlib/

rather than the old version of the library placing it  .h headers in the root.

<hash>-cddlib-0.94j/include/

So options are

get upstream to #include "cddlib/setoper.h" (and the rest of the directly pathed includes)

Patch it in the derivation

Take a look at the library is being built...and why it differs from 0.94j to 0.94l ...... and see if can be symlinked (botched).

not sure why it's subpathing these .h file now?
