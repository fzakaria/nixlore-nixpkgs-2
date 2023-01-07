From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 07:56:44 +0000
Message-ID: <209063.rc1063972830@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063972830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

Alright after seven minute-long `git blame`s I found these issues:

- https://github.com/NixOS/nixpkgs/issues/108111
- https://github.com/NixOS/nixpkgs/pull/108200

The commit message for this PR needs to give this background.

More info:

- https://bugzilla.redhat.com/show_bug.cgi?id=1830472

I'm still investigating this.  Pretty sure we do not need to overhaul the entire `stdenv` fixpoint, on every platform in order to fix this.
