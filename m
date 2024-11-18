From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 18 Nov 2024 19:11:32 +0000
Message-ID: <205690.c2483892899@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-2483892899
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to try to build `hello` with structuredAttrsByDefault.

Before the build starts, output is flooded by eval warnings like this:
```
warning: In a derivation named 'perl-5.40.0', 'structuredAttrs' disables the effect of the derivation
attribute 'disallowedReferences'; use 'outputChecks.<output>.disallowedReferences' instead
```
I'm addressing this in NixOS/nixpkgs#357054.

One of the first failures is glibc trying to append makeFlags like `makeFlags="$makeFlags ..."`, which is not going to be structuredAttrs-safe. Opened NixOS/nixpkgs#357052 to fix this and many more following same/similar patterns.

One of the next failures is related to `substitute` / `substituteAll` not replacing everything they should, because they are missing values. This lead me to refactor how bash builders load their structured attributes consistently in NixOS/nixpkgs#357053.

This also highlights another problem: `substituteAll` is incredibly annoying to migrate to structuredAttrs, because missing replacements just go unnoticed. Thus, we should solve NixOS/nixpkgs#237216 first. For this, we should use [`replaceVars` ](https://github.com/NixOS/nixpkgs/pull/301350) consistently - which would give us clean error messages when migrating to structuredAttrs, because the required derivation arguments were missing. Also see NixOS/nixpkgs#339303, which we might need as well.

*I can't edit the issue's description, if somebody could add the mentioned issues / PRs, that would be great.*
