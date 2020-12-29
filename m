From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 12:29:48 +0000
Message-ID: <107871.c752058819@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-752058819
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the idea.

Regarding a different language: I'm not sure a bash-free build would sell well since you lose stdenv, but I'm all for writing a different-language script to do the actual logic and using it from the bash builder (like for configuring the kernel, where the logic happens in perl).

> there are no cycles in the module dependency graph

That should be a safe assumption: modules can't be loaded if their dependencies aren't loaded yet.
