From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 26 May 2026 16:44:51 +0000
Message-ID: <205690.c4546367743@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4546367743
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar I asked a similar question in https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3094595054

For context, `builtins.derivation` handles derivation attrs quite differently depending on whether `__structuredAttrs` is enabled.

When disabled, attrs are generally injected via environment variables unless `passAsFile` is used.

When enabled, only attrs in `env` become exported environment variables. All other attrs are serialized into `NIX_ATTRS_JSON_FILE` and `NIX_ATTRS_SH_FILE`. See [docs](https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs).

`NIX_ATTRS_SH_FILE` does not export environment variables; it initializes shell variables. Bash shell variables do not have a size limit.

Further, `ARG_MAX` / `MAX_ARG_STRLEN` issues arise when spawning a new process and passing large argv/env payloads. They do not apply to calling a shell builtin within the current shell process; `printf` is a bash builtin.

So if the replacement were `/usr/bin/printf` or another external command, then yes, this could run into exec-size limits. But `printf %s "$foo"` itself should not.

---

Aside: we should probably have a "passing large values into derivations" section in the nixpkgs manual and/or wiki and/or nix.dev. I'd be happy to review something along those lines.
