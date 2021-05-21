From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pr-tracker: init at 1.0.0
Date: Fri, 21 May 2021 18:55:54 +0000
Message-ID: <123914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123914
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://git.qyliss.net/pr-tracker/tag/?h=1.0.0

This is the project behind https://nixpk.gs/pr-tracker.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Instructions for Testers

After building, run using:
```
systemd-socket-activate \
  -l 0.0.0.0:8000 \
  ./result/bin/pr-tracker \
    --path /path/to/local/nixpkgs \
    --remote origin \
    --user-agent 'pr-tracker' \
    --source-url https://example.com/pr-tracker.tar.gz \
    </path/to/your/github/api/token
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123914
base-commit: 630b43c77fb02ad87ff7b5ac8c72e5f1e4980c75
