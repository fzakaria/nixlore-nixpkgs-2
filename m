From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Check module system example syntax
Date: Sat, 09 Oct 2021 13:14:53 +0000
Message-ID: <141103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141103
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Check the syntax of NixOS / module system examples. Non-Nix examples have been split out since #136909, so it's now feasible to check the syntax.

We could prepend `p: with p;` to the expressions to make Nix's scope checking ineffective. (Normally a bad but unavoidable side effect of `with`, but useful here.)
```
$ nix-instantiate --eval --expr 'x: with x; pkgs.runCommand "foo" {}'
<LAMBDA>

$ nix-instantiate --eval --expr 'x: with x; {"I am": "JSON"}'
error: syntax error, unexpected ':', expecting '.' or '='

       at «string»:1:19:

            1| x: with x; {"I am": "JSON"}
             |                   ^

```
It can run in a derivation as well because it doesn't need the store.
So we can add a function in Nixpkgs that performs the check and invoke it in the NixOS test list. Despite it not being a vm test, this should be fine.
Other consumers of the module system can then do the same.

(A purely evaluation-based checker is possible using a hacky way to achieve an "eval" function in Nix. This alternative probably won't perform very well, as we generally prefer to spend time in the sandbox, where things can run in parallel.)

**Metadata**

* homepage URL: https://nixos.org

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141103
