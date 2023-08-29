From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module system: self import regression
Date: Tue, 29 Aug 2023 07:54:16 +0000
Message-ID: <252096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252096
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`./zeus.nix`:
```nix
{
  imports = [
    ./zeus.nix
    # some more imports
  ];
  # some more config
}
```

Found this little mistake while upgrading a rather old system that hadn't run since 2018 or 2019. Of course a self import is completely redundant and therefore unnecessary, but if you make this mistake by accident, the module system shouldn't confront you with the worst error, which is the stack overflow (which doesn't have a trace or debugger support yet. tbd: https://github.com/NixOS/nix/pull/8879)

The problem is with disabledModules scanning, resulting in an ever diverging `concatLists`.

I suspect this regression was introduced by the disabledModules improvement where disabling a module also disables its imports, but I haven't tested this hypothesis. We wouldn't want to revert that anyway, so probably best to focus on a solution instead.

### Steps To Reproduce

Write a configuration like the above and evaluate it.

### Expected behavior

Just deduplicate the module as usual, or maybe report a warning, because it is a bit silly to have a self import.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@roberth @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252096
