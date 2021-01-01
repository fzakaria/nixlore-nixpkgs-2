From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Unable to compile VirtualBox kernel modules with kernel 5.10
Date: Fri, 01 Jan 2021 22:56:48 +0000
Message-ID: <107648.c753400621@nixpkgs.nixlore.dev>
In-Reply-To: <107648@nixpkgs.nixlore.dev>
References: <107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107648#issuecomment-753400621
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but the patch includes ifdefs, so it should work on both kernel versions.

Only adding patches in some conditions is discouraged in nixpkgs. After doing version bumps, patches might not apply cleanly anymore, but it's not caught during review if only tested on a variant where the patch is "hidden by the condition".

In the case of virtualbox, imagine a reviewer testing manually while on a stable kernel. They'll never realize the patch doesn't apply anymore, as it's not in the derivation they built.
