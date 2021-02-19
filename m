From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coq setupHook searches paths of the form $prefix/lib/coq/$version which is not standard
Date: Fri, 19 Feb 2021 15:19:07 +0000
Message-ID: <113695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113695
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following choice of path pattern (`lib/coq/${coq-version}/user-contrib`) in coq setupHook
https://github.com/NixOS/nixpkgs/blob/e88bfd7c92849e4da5dd8dbed0f06b46261e3c72/pkgs/applications/science/logic/coq/default.nix#L141-L146
leads to a complex setup where coq packages installing themselves via `make DESTDIR=$(out) install` would not assign the right path for their binaries (ie `lib/coq/user-contrib` instead of `lib/coq/${coq-version}/user-contrib` which is expected by the setup hook). The flag `COQMF_COQLIB=lib/coq/${coq-version}` of `make install` makes up for this and makes `coqPackages` work as expected in the end. (For Coq versions 8.6 and below, `DESTDIR` does not seem to work anyway, so we usually divert the `COQLIB` from its intended use or rely on other trickery if necessary).

However, I am not sure why this irregularity was there in the first place. The only use-case I can imagine would be to give the possibility to install several versions of Coq (with different `major.minor` version) at the same time with no conflicting Coq libraries. I wonder if there is a concrete application in nixpkgs or elsewhere, or whether I am missing something? If not I would be in favor of turning `lib/coq/${coq-version}/user-contrib` into the standard `lib/coq/user-contrib`.

@jwiegley it looks like you were the one would introduced this, and it never changed since then. Could you enlighten me?

CC @gares who pointed out the fact this is nonstandard.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113695
