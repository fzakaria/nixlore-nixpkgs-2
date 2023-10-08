From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils on darwin
Date: Sun, 08 Oct 2023 15:19:42 +0000
Message-ID: <259731.c1752053890@nixpkgs.nixlore.dev>
In-Reply-To: <259731@nixpkgs.nixlore.dev>
References: <259731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259731#issuecomment-1752053890
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@holymonson anything in minimal-bootstrap is linux only due to the base sources only being x86 and x86_64 linux even if some of the stuff up the chain is Unix agnostic so thats why it lives in os specific linux & is its own isolated package set under `pkgs.minimal-bootstrap.*`

---

I was under the impression we hadn't plugged minimal bootstrap into the main package set yet and it still all used higher level bootstrap tarballs?

I guess this is just evaluation. Maybe we need an if linux else {} (or get attr names of bootstrap sources) on the callPackage or the in the minimal-bootstrap/default.nix

---

Edit: LMK if that works and what you think @emilytrau
