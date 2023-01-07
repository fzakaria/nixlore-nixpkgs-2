From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 08:25:18 +0000
Message-ID: <209063.rc1063975470@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063975470
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

I'm having a hard time believing that this is the reason for the urgency.

If this was the reason for such a rush, we could simply [update the bootstrap-files](https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362225258) instead.

That's not a long-term solution, but the copy-and-pasting business in this PR, and imposing the rebuild costs on all platforms (instead of aarch64) isn't a long-term solution either.

Rebuilding the aarch64 bootstrap-files is an easy-to-revert change.  This PR is not.
