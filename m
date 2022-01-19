From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Experiment: CODENOTIFY
Date: Wed, 19 Jan 2022 17:56:02 +0000
Message-ID: <155440.rc788004703@nixpkgs.nixlore.dev>
In-Reply-To: <155440.rc786355032@nixpkgs.nixlore.dev>
References: <155440@nixpkgs.nixlore.dev> <155440.rc786355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155440#discussion_r788004703
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,19 @@
> +name: Ping maintainers
> +
> +on:
> +  pull_request:
> +    types: [opened, synchronize, ready_for_review]
> +  push:

> We can always restrict ourselves to using only the top-level entry first then discuss that issue later on.

How?

If it can't be restricted via tooling to the top-level file it needs to be discussed first.

> IMHO the experiences with large files (all-packages.nix, release notes, …) have taught that they are rather ugly to work with and distributing content from a central file to the place it actually refers to is a good idea.

Currently maintainers could be set via `meta.maintainers` or `CODEOWNERS`. It is in a _predictable_ position, either at the top or the bottom of the tree. It can be easily inspected manually or for `meta.maintainers` it can be queried it using `nix`.

With this approach it can be set anywhere, can't be easily inspected manually and it can only be queried via a custom tool?
