From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift package error
Date: Mon, 04 Dec 2023 14:19:26 +0000
Message-ID: <243681.c1838734577@nixpkgs.nixlore.dev>
In-Reply-To: <243681@nixpkgs.nixlore.dev>
References: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681#issuecomment-1838734577
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I [posted](https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1838616823) my solution to the neighbouring thread, which I used to build another swift app which requires packaging.

I verified it works both for `nix-shell` and flakes' `nix develop` on the latest nixpkgs-unstable (to the date).

However, I haven't managed to make it work with `nix shell` because the workaround used requires overriding stdenv (and I'm not sure it's easy enough with `nix shell` though I didn't bother TBH, as `nix develop` is just fine for my needs)

---

**UPD**: `nix shell` evaluates flake' `package` attribute and is a tool for temporary accessing a package, hence not applicable here. 

Effective difference between `nix-shell` and `nix develop` is that the former permits impurity OOB. To match this behaviour, pure-by-design `nix develop` should be called with `--impure` flag
