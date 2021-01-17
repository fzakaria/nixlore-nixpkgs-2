From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/multiple-outputs.sh: fallback to REMOVE if out isn't in outputs
Date: Sun, 17 Jan 2021 21:30:17 +0000
Message-ID: <109599.c761883407@nixpkgs.nixlore.dev>
In-Reply-To: <109599@nixpkgs.nixlore.dev>
References: <109599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109599#issuecomment-761883407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing in the current or planned PR should change cases where `$out` is used (the majority).

AFAIK `REMOVE` only works for the `moveToOutput` function &ndash; but yes, it's meant to change that move into a remove.  The usual `${!outputFoo}` will fail (I think we have that set for undefined variables in stdenv now), so standard configure phases would fail with it, I expect.
