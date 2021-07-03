From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/doc: convert "Chapter 58. Writing NixOS Modules" to CommonMark
Date: Sat, 03 Jul 2021 14:37:10 +0000
Message-ID: <129136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129136
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Note for reviewers

Thank you for reviewing this PR. :-)

This PR also fixes a small typo in [Example 58.12](https://nixos.org/manual/nixos/unstable/#ex-submodule-attrsof-definition), it should be "*Definition* of attribute sets of submodules" :-)

The conversion of the examples is done manually, I handle examples in the following way:

The example itself:
```md
::: {#ex-the-id-of-the-example .example}
::: {.title}
**Example: The Name of the Example**
:::
The content of the example.
:::
```
Mentioning a example:
```md
See [Example: The Name of the Example](#ex-the-id-of-the-example) for more details.
```
It seems that CommonMark -> DocBook (using Pandoc) won't convert `.example` into `<example></example>`, but I still used `.example` because DocBook will be dropped one day and CommonMark -> HTML (using Pandoc) will produce `` which I think will be fine to handle.

If you have a better idea about how to handle examples feel free to comment, thanks!

---

###### Motivation for this change

- [Related GitHub project](https://github.com/NixOS/nixpkgs/projects/37)
- [Related Discourse post](https://discourse.nixos.org/t/happy-docsgiving/10214/28)

###### Things done

Do conversion of eight files from DocBook to CommonMark per [RFC 72](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md).

- `nixos/doc/manual/development/option-declarations.xml`
- `nixos/doc/manual/development/option-types.xml`
- `nixos/doc/manual/development/option-def.xml`
- `nixos/doc/manual/development/meta-attributes.xml`
- `nixos/doc/manual/development/importing-modules.xml`
- `nixos/doc/manual/development/replace-modules.xml`
- `nixos/doc/manual/development/freeform-modules.xml`
- `nixos/doc/manual/development/settings-options.xml`

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129136
base-commit: 188eff0cc7f3587dfba106893c15f18de95a52a8
