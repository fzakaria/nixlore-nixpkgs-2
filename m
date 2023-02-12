From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 22:34:34 +0000
Message-ID: <209870.c1427150322@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1427150322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No stdenv on aarch64 right now: https://hydra.nixos.org/build/208989587

Something went wrong when did the second rebase; I think `origin/staging` moved from a55c80886c93da0d1db569bf34c95a8639267c64 to 8e2a123807ad72ce061b449a85825a187ad17464 and I didn't realize I was rebasing across a whole new `staging` iteration.

Edit: ah yes, when `callPackage`ing a function which has default arguments, default arguments from the enclosing scope are ignored.  I wonder if we can fix this; the priority should be swapped the other way since the call site is more specific (one function, many call sites).
