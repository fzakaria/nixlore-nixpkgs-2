From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 02 Jun 2024 22:17:09 +0000
Message-ID: <248547.r2092614351@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#pullrequestreview-2092614351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is far from the first time I'm reading this so my vision may have got blurry. I still hold that

1. there's a benefit to persisting a variant of this patch - as a piece of knowledge - in Nixpkgs git history, and to making the patch more available for experimentation;
2. there's no reason to hold the patch back. In particular:
   1. The change has no effect on the default Nixpkgs instantiation, and so has no security implications for users unless they explicit opt-in into the experimental functionality.
   2. We do have a deprecation mechanism for evalModules' options, so we will be able to phase the patch out if it becomes stale

IMO neither this patch nor the LD_AUDIT-based approaches seem to solve the LD_LIBRARY_PATH/DT_RUNPATH priority issue in its entirety: we should pursue and explore both.

---
EDIT(2024-06-02 23:03 UTC), in reaction to Ma27's latest message:  I think we've already shared all opinions, and I suppose it's time we acknowledged we can't reach a consensus. The change won't go through without a consensus. Reaching out with the upstream is the next available action

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
