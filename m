From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Thu, 08 Oct 2026 20:40:57 +0000
Message-ID: <205690.c6068652423@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-6068652423
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hurray, the `buildPython*` functions now also set `__structuredAttrs = true;` by default (on staging).

This is not my work, but I thought it might be good to mention here, because a) it's a very nice improvement and b) it means it's no longer necessary to add it in modernization / cleanup PRs (in fact, please don't). Python has a very large package set and I plan on cleaning up the existing redundant values if someone else doesn't do it first and I'm looking into possibly enforcing it via an extension of https://github.com/NixOS/nixpkgs/pull/564651 . ~Until this has landed on master, new packages still need it because nixpkgs-vet doesn't allow new packages that don't enable it.~

As a side note (since there is some overlap in modernization efforts), Python, Rust and Go all are `strictDeps = true;` by default as well, so no need to add those explicitly either.

Using an updated version of https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4703218444 :

```
{
  __structuredAttrs = {
    false = 63005;
    true = 49411;
    unset = 170;
  };
  strictDeps = {
    false = 57959;
    true = 54457;
    unset = 170;
  };
}
```

As expected, a massive jump, we are now at ~44% `__structuredAttrs` and ~48% `strictDeps`.
