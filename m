From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Sat, 20 Aug 2022 20:39:58 +0000
Message-ID: <187620.c1221404960@nixpkgs.nixlore.dev>
In-Reply-To: <187620@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#issuecomment-1221404960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually noticed that I could write tests for this :thinking: I'll do that tomorrow when I have time.

The plan is to generate the tests from the display managers with shells and their respective files e.g bash = `.bash_profile`, `.bash_login`, `.profile`, zsh = `.zprofile`, `.zlogin`, etc.

That would result in a matrix / attribute set with tests named `${dm}-${shell}-${file}`.

**Resources**

 - [sddm tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/sddm.nix)
 - [all-tests.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix) (not sure if it'll have to be merged with the generated tests or if it iterates through the test attribute set...)
 - [`listToAttrs`](https://nixos.org/manual/nix/stable/expressions/builtins.html#builtins-listToAttrs)
 - [`genAttrs`](https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L413)

Not sure if that would blow up the size of this PR and would thus have to be moved into another one that has to be merged before this one. Feedback is welcome. It'll probably be in multiple commits anyway, so rebasing and moving it to a new PR wouldn't be too much of an issue.
