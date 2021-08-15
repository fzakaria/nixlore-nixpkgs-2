From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] ndpi: add patch for CVE-2021-36082
Date: Sun, 15 Aug 2021 18:12:35 +0000
Message-ID: <134260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134260
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-36082
#132144

See  #134234 for master.

The patch to `processClientServerHello` does two things:
 - guards every use of `ja3_str_len` with a check to ensure it's smaller than `JA3_STR_LEN`
 - uses `JA3_STR_LEN` in place of `sizeof(ja3_str)`. I don't think this really makes any difference when used on a stack variable as long as it remains a single-byte underlying type, but I included it anyway.

It should be possible to confirm that given the patch, every use of `ja3_str_len` is indeed now guarded.

There's also another change included in upstream's fix commit, affecting `ndpi_netbios_name_interpret`, seemingly totally unrelated. This is just appropriately decrementing the recorded `inlen` as it consumes the first element of `in`. Could in theory lead to a 1 element OOB access, but don't know if this is also exploitable - CVE doesn't mention it. Included anyway.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134260
base-commit: 8ac785da9843aa110caeed6c912875e46a415a11
