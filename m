From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.2.1 -> 3.0.0
Date: Sun, 13 Dec 2026 18:59:56 +0000
Message-ID: <593854.r6321602510@nixpkgs.nixlore.dev>
In-Reply-To: <593854@nixpkgs.nixlore.dev>
References: <593854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593854#pullrequestreview-6321602510
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built x86_64-linux: default features, plus `--no-default-features` with `pimdir,rustls-aws,imap`. Tests pass, binary runs, docs and completions are installed. LGTM after a rebase, a few nits:

- `env.NIX_LDFLAGS = "-rpath ..."` looks unneeded. The cargo setup hook forces system sqlite and the ld-wrapper already puts sqlite and aws-lc in the RUNPATH. I built the pimdir variant with it emptied and got the same RUNPATH, and postInstall ran fine. Do you have a case that fails without it? If not, I'd drop it, since it currently applies to every build (including non-pimdir, mingw, darwin).
- The mingw `sqlite'` override would be better fixed in `sqlite` itself, or at least left with a TODO pointing at an issue.
- `__darwinAllowLocalNetworking` only allows localhost, so the comment could say the tests bind local sockets rather than "require network".
- Release note: needs a rebase (conflict), and per the docs bot something like "`himalaya` 3.0.0 is a low-level CLI and drops ..." reads better than "brings breaking changes / It becomes".
