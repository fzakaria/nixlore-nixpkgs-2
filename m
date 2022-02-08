From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd unit options have problematic merging, checking and defaults
Date: Tue, 08 Feb 2022 12:11:15 +0000
Message-ID: <158606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158606
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Merging and checking of systemd unit options is subpar, relying on non-local error-prone information. The heuristic is as follows:

 - If all defs are a list, emit multiple lines for each item
 - If no defs are a list, emit a single line for each item and require that all defs are equal

This leads to problems when the user, or any NixOS module defines a value that should have been in a list or vice versa. What's worse it that it "just works" in many cases, as long as the user doesn't try to set their own value. This means that such problems can remain latent for a long time.

Previously the error message was completely incomprehensible, but I'm proposing a "fix" for that part of the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. define a NixOS module with an `ExecStartPre = "foo";`
2. use the module
3. try to extend the `ExecStartPre` in the user configuration
4. error message (should have been in a list all along)

### Expected behavior

Systemd options have proper merging and checking functions that just work.
The module system offers a lot to make this feasible, like
 - `types.coercedTo` to upgrade values to lists when appropriate
 - `freeformType` so proper options can be added incrementally

### Additional context

https://github.com/NixOS/nixpkgs/issues/120617 can also be solved with `freeformType`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158606
