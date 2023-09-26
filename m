From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 26 Sep 2023 10:06:54 +0000
Message-ID: <255547.c1735231769@nixpkgs.nixlore.dev>
In-Reply-To: <255547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#issuecomment-1735231769
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick thought (I haven’t spent time considering all the implications), but instead of a numerical ordering, would it make sense to use a DAG like [home-manager does](https://github.com/nix-community/home-manager/blob/a88df2fb101778bfd98a17556b3a2618c6c66091/docs/writing-modules.adoc#option-types)?
> 
> This might make using entries with `[value=N]` controls somewhat unreliable, but I suspect that’s the case even with numbered ordering.

During my original rework I decided against doing something like this especially because it may end with an inconsistent ordering of options. I quite like the way this PR deals with it by recommending referencing existing entries' order.
