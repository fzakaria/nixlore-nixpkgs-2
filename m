From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 23 Jun 2020 22:13:30 +0000
Message-ID: <91380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tlsprofiler allows to test if a TLS server adheres to [Mozzilla's server side TLS recommendations](https://wiki.mozilla.org/Security/Server_Side_TLS#Recommended_configurations). NixOS also relies on these guidelines for [Nginx](https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/web-servers/nginx/default.nix#L89-L103), implementing the "intermediate" profile as a configuration flag. The original authors of Tlsprofiler provide a web version [here](https://tlsprofiler.danielfett.de/).

Tlsprofiler makes use of Nassl/SSLyze, which have been merged [recently](https://github.com/NixOS/nixpkgs/pull/89034). It does, however, rely on a forked version of [Nassl](https://github.com/fabian-hk/nassl/tree/tls_profiler) and [SSLyze](https://github.com/fabian-hk/sslyze/tree/tls_profiler). In contrast to the Nixpgks version of SSLyze, I had to disable the tests as virtually all are online. They passed just fine though: https://gist.github.com/veehaitch/a7eb5164ff1480dd47da3500509897d3

One may use Tlsprofiler as a Python 3 package or as a command line application; see `tlsprofiler -h` for further information.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91380
base-commit: 647821e8e0e55e47b07f0a1c54e76749eeb91b00
