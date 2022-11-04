From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Fri, 04 Nov 2022 17:55:02 +0000
Message-ID: <195359.rc1014314666@nixpkgs.nixlore.dev>
In-Reply-To: <195359.r1168970577@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.r1168970577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r1014314666
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,49 @@
> +
> +# `patchActivation` hooks {#sec-patchActivationHooks}
> +
> +These hooks provide shell-specific utilities (with the same name as the hook) to patch shell scripts meant to be sourced by software users.
> +
> +The typical usage is to patch the "activation scripts" inside `$out/bin`;

@ShamrockLee sorry for the long waiting time. I was kind of procrastinating taking another look at the documentation. This PR always produced a weird feeling, because I could not get rid of the impression of not fully understanding what the new feature does.

Took a look again today, and now I see the problem: You call these wrappers "activation scripts", and that confused the hell out of me. [`activationScript`](https://nixos.org/manual/nixos/stable/#sec-activation-script) is a completely unrelated concept in NixOS (and in itself misleading, because too low-level for most users to care about).

Since Nixpkgs users with high probability are also NixOS users, I expect the "activation" part of the naming to produce lots of confusion for other readers, too.

Please correct me if I'm wrong here. I understand your patch tools are for wrapper scripts around binaries in packages. They should not be called "activation scripts", for the above reason. If you confirm that understand this correctly, I reluctantly veto this PR until we find a more suitable name. Sorry for the additional work that would entail for you.

Proposal: `patchWrapper` hooks.

PS: Other than that, I think this is amazing work! Thanks a lot.
