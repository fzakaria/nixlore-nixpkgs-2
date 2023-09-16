From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 19:09:09 +0000
Message-ID: <199660.c1722296117@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722296117
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SRI is an actual standard, with [a precise definition](https://w3c.github.io/webappsec-subresource-integrity/#the-integrity-attribute), and silently diverging from it would be problematic IMO for anyone:
- writing tooling around nix (like maintainer scripts, autoupdaters etc.) ;
- working on supply-chain integrity, for instance wishing to check hashes in nixpkgs correspond to what is expected, or ;
- otherwise trying to contribute to nixpkgs, who'd need to learn about yet-another custom (and undocumented) encoding and which fetchers support it or not.

That's already a significant problem with the legacy “base32” encoding; I legitimately do not understand the motivation for (re)creating more of those issues, that will stay in nixpkgs for at least another decade.
Sure, it would allow derivations to use `hash` without doing an hex-to-base64 conversion, but in doing so we lose most of the advantages of `hash` using a well-defined standard.
