From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Fri, 15 Sep 2023 10:11:15 +0000
Message-ID: <253713.c1721022966@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1721022966
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another casualty of stale binaries:

`gcc-8` (used in `bootstrapTools`) uses response files for a linker as soon as there are response files in it's inputs.
`gcc-12` does not exhibit this behaviour. Normally it would not be an issue if `expand-response-params` would alsays be available. But it's not available in early bootstrap.

This makes it harder to use response files unconditionally for things like https://github.com/NixOS/nixpkgs/pull/255192
