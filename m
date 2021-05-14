From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 10:34:08 +0000
Message-ID: <122322.c841161627@nixpkgs.nixlore.dev>
In-Reply-To: <122322@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#issuecomment-841161627
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fixpoint is still required if this package is still to expose its TeX package, right? Not sure if that is worth it though.

Yes, but the fixpoint you were trying to do is probably impossible: a derivation cannot depend on itself (e.g. because it would contain its own hash). It's part of why `pkgs` has to be in `passthru`.
