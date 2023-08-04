From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Fri, 04 Aug 2023 15:22:41 +0000
Message-ID: <219567.c1665780702@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1665780702
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix run` does not work, because `meta.mainProgram` is missing.

For `nix run` this should be a thing of the past as newer versions of nix assume `${pname}` is the main program.
See [post](https://discourse.nixos.org/t/lib-getexe-best-practices-discussion-thread/31290/5?u=roberth) for design considerations.
That's part of a discussion about `lib.getExe` behavior, for which such logic was soft reverted in
 - https://github.com/NixOS/nixpkgs/pull/246386

This design choice makes the addition of `meta.mainProgram` values relevant again, but for a subtly different reason.
