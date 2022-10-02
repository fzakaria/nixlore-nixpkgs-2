From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 12:16:20 +0000
Message-ID: <191171.c1264629353@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264629353
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thanks to changes like this, you have to treat nixpkgs as everything is kernel space, as it is often unreasonably hard to figure out changes without actively tracking development of nixpkgs itself. Case in point:

* nixpkgs has now started rejecting derivations defined downstream that it accepted before (even derivations produced by tools provided by nixpkgs itself, see #193310!).
* The feature that rejects the derivations is barely documented now and was completely undocumented before, so users don't know it.
* The error message does not tell you *what* part of nixpkgs causes this error and how to disable the check. Downstream users will not be aware that the check is optional, unless they dig through the backtrace or bisect nixpkgs.
* Even worse: There is no clear reason for forcing this check upon downstream users – having arbitrary extra stuff in `meta` is unproblematic.

Overall, the question is not »Can we break userspace?«, because we can, but whether we should.
