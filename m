From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sat, 02 May 2026 23:05:58 +0000
Message-ID: <205690.c4364911782@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4364911782
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another open issue related to `passAsFile`

Would it make sense to add a `passAsFileHook` that re-implements `passAsFile` when `__structuredAttrs = true`?

I assume when `__structuredAttrs = true`, `passAsFile` itself gets passed in as a normal bash/json array.

Eventually, `stdenv` could even warn when `passAsFile` is used without `passAsFileHook`.

Pros:
1. derivations using the hook could continue to use `passAsFile` with and without `__structuredAttrs`.
2. More convenient than repeatedly doing `printf %s "$foo" > foo`.

Cons:
1. Derivations couldn't trust (e.g.) `[ -n "${fooPath:-}" ]` to imply `__structuredAttrs` state
   (but we don't _need_ to enable such a hook by default).
2. `passAsFile` and `__structuredAttrs` are nix features, while stdenv and hooks are nixpkgs features.
