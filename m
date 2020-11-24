From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: fix tests on ppc64
Date: Tue, 24 Nov 2020 09:24:15 +0000
Message-ID: <104742.c732768990@nixpkgs.nixlore.dev>
In-Reply-To: <104742@nixpkgs.nixlore.dev>
References: <104742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104742#issuecomment-732768990
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was thinking it was not possible to use `$NIX_CC/nix-support/dynamic-linker` or `binutils.dynamicLinker` since they provide full paths, but maybe something like
`last (stringSplit "/" binutils.dynamicLinker)` would be sufficient? Then we would at least be able to keep bintools-wrapper the single source of truth for this info.
