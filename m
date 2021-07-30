From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Options declared under a freeformType don't have declaration locations
Date: Fri, 30 Jul 2021 15:44:19 +0000
Message-ID: <132085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132085
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See the [unstable manual](https://nixos.org/manual/nixos/unstable/options.html#opt-services.wordpress._name_.package): the `services.wordpress.<name>.*` options aren't declared by any file (it's actually `<unknown-file>`, but that's stripped at some point).

I think this is most likely because they are declared inside a `freeformType`:
https://github.com/NixOS/nixpkgs/blob/44b0d80303d55c38210785a474e92a7e01e133c3/nixos/modules/services/web-apps/wordpress.nix#L271
but I don't know the module system well enough to troubleshoot this.

### Additional context
This was causing the https://search.nixos.org unstable channel import to [fail](https://github.com/NixOS/nixos-search/runs/3176800851?check_suite_focus=true#step:12:304) because of an `IndexError` which should be fixed by https://github.com/NixOS/nixos-search/pull/330.

### Notify maintainers
This is an issue of the module system, so pinging @Infinisil @nbp @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132085
