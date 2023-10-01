From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 17:50:32 +0000
Message-ID: <257458.c1742151857@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742151857
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Read accesses to those shouldn't break anything, as the option isn't removed, and the assertion won't be triggered by reading it. However, yes, those all should be changed to pkgs.config, as that is more correct.

Oh I mean broken as in *those config options* are broken: if `pkgs` is set explicitly and one wants to set any of the options those module read, you're SoL. There's no migration path available here since the assertion prevents you from setting them temporarily in `nixpkgs.config` to be read by modules as a workaround.
It's not more correct, it's just currently impossible to set both `enableAllFirmware` and `pkgs` since you'll hit a `error: attribute 'allowUnfree' missing` error from it trying to check for that config entry. All reads and writes must be removed from nixpkgs.

> This was already the case before, in fact that's the entire rationale for this PR.

At least one could `import <nixpkgs. { inherit (config.nixpkgs) config; }` previously. I'd argue this introduces a new footgun now that module authors must beware of an option they should never set or read from - though a gun pointed at nixpkgs contributors may be better than one pointed at users I suppose. Also reading from `pkgs.config` was likely more correct from the start (assuming that using `config` is even correct to begin with, which I won't comment on)
