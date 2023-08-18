From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Fri, 18 Aug 2023 05:17:40 +0000
Message-ID: <199599.r1583863621@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#pullrequestreview-1583863621
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Any simplification to a security-critical component is imo welcome. Especially, making it not rely on FS lookups as much is great, since these are notoriously difficult to get right (many levers to manipulate as an unprivileged user to try and trick the wrapper, and very race-prone).
- I've spent some time staring at the wrapper diff and am reasonably convinced that it doesn't introduce any new vulnerability. All the checks removed seem to be made redundant by the preprocessor-hardcoding of `SOURCE_PROG`.
- Fixes a (valid) reported bug and adds new regression tests. Existing tests all still pass.
- The requirement for having a C compiler to build new wrappers has been discussed a lot on this PR. I can understand differences in opinion here, but I think @robryk has made a good job justifying that in practice the effects are likely to be roughly inexistant. Summarizing: there are many things one can do in their NixOS configuration that can end up requiring a C compiler (overrides, incl. some that already exist via NixOS modules options), and any common SUID wrapper should already be getting built by Hydra via NixOS tests. In absence of a well defined policy, I don't think we should apply extra arbitrary standards here without a strong motive.

I'll give a few more days for anyone to veto this, otherwise happy to press the merge button myself.

Reviewed-by: delroth <delroth@users.noreply.github.com>
