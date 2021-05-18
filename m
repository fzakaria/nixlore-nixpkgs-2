From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rxvt-unicode: 9.22 -> 9.26; rxvt, mrxvt, eterm: set knownVulerabilities
Date: Tue, 18 May 2021 15:29:33 +0000
Message-ID: <123531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123531
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

>  In rxvt-based terminals, ANSI escape sequence ESC G Q (\eGQ, \033GQ, \x1bGQ)
>  queries the availability of graphics and the response is received from stdin.
>  However, rxvt responds to the query with a newline-terminated message, which
>  is ******** and exposes ******-wide gaping security holes in many popular CLI
>  programs when executed inside an rxvt terminal window.

https://www.openwall.com/lists/oss-security/2021/05/17/1

> The issue was quietly fixed in rxvt-unicode upstream in 2017. Most Linux
> distributions ship unpatched rxvt-unicode 9.22 (2016-01-23) because the
> first official fixed release version is rxvt-unicode 9.25 (2021-05-14).
> Yes, version numbers 9.23 & 9.24 were skipped in upstream. In any case,
> the vulnerability still counts as 0day against non-unicode rxvt 2.7.10,
> and forks such as mrxvt 0.5.4 and Enlightenment's eterm 0.9.7 terminal.

- Updated rxvt-unicode to 9.26
- Marked the other terminals with knownVulerabilities

In fact I think we should drop those unmaintained terminals after the branch-off, rxvt has not seen a release in close to 20 years!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123531
base-commit: 40f26dfd652647880a6ec5b7d2f61acf47ff534f
