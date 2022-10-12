From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 19:26:57 +0000
Message-ID: <195359.rc993822332@nixpkgs.nixlore.dev>
In-Reply-To: <195359.rc993077415@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.rc993077415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993822332
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,51 @@
> +
> +# `patchActivationBash`, `patchActivationCsh`, `patchActivationFish`, `patchActivationPosix` {#sec-patchActivationHooks}
> +
> +These hooks provide utilities to patch
> +shell scripts meant to be sourced (e.g. the "activate" scripts).

The hooks are to patch the scripts meant to be sourced *by the software users*, not the implementation of another setup hook. A setup hook can get all it needs by the `substitutions` attribute and the `@foo@` syntax already, while the target scripts are provided by the upstream and might not be patch-able through string-finding-and-replacing.

Reworded.

> This should be followed by the list of hooks.

There seems to be two places to document the setup hooks inside the Nixpkgs Manual, one is [6.7. Package setup hooks (ssec-setup-hooks)](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks), the other is [Chapter 16. Hooks reference (chap-hooks)](https://nixos.org/manual/nixpkgs/unstable/#chap-hooks). Which one should I go for?

Update: I opened #195759 for this problem.
