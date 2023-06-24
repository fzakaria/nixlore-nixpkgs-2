From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokernel: init at 2.0.1
Date: Sat, 24 Jun 2023 14:08:26 +0000
Message-ID: <239593.c1605524135@nixpkgs.nixlore.dev>
In-Reply-To: <239593@nixpkgs.nixlore.dev>
References: <239593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239593#issuecomment-1605524135
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some intricacies on how the kernel bridge injection works, which might require some additional patching on NixOS. Essentially there's a script that gets injected in to the kernel build process, so the tests must run in the same environment as you'd run a regular kernel build. Plus some shebang patching.

You might gain some insight from https://github.com/oddlama/autokernel/issues/2 and from a [previous effort here](https://github.com/lovesegfault/nixpkgs-kernel-redux/blob/main/kconfig/autokernel.nix).
