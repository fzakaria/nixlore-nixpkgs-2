From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nix-darwin/home-manager] manual-combined.xml fails to validate
Date: Tue, 18 Oct 2022 20:54:22 +0000
Message-ID: <196651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196651
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
I use nix flakes to manage my local darwin config, and started getting that `manual-combined.xml to validate error`. After doing a bit of git bisect I tracked it to commit https://github.com/NixOS/nixpkgs/commit/6259b29f290e27b8853982bfded52d3f0653bdc2

Build anything after https://github.com/NixOS/nixpkgs/commit/6259b29f290e27b8853982bfded52d3f0653bdc2  when using both nix-darwin and home-manager to manage your local system and you will see the error.

Build anything before, such as https://github.com/NixOS/nixpkgs/commit/46e516e4434ca65e31ecb1e3df4f03c7e2fe953d and the error goes away.

NOTE: this does not appear to be an issue with either nix-darwin or home-manager

### Build log
```
error: builder for '/nix/store/38i5bxw4h8d5ngijf9j6pbqvfin5vcz5-darwin-manual-combined.drv' failed with exit code 3;
       last 10 log lines:
       > manual-combined.xml:14: element variablelist: Relax-NG validity error : Did not expect element variablelist there
       >     10         <para>Nix modules for darwin.</para>
       >     11   </preface>
       >     12      <chapter xml:id="sec-options">
       >     13   <title>Configuration Options</title>
       >     14    <variablelist xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="configuration-variable-list" xml:base="generated/options-db.xml"><varlistentry><term xlink:href="#opt-_module.args" xml:id="opt-_module.args"><option>_module.args</option></term><listitem><para/><para><emphasis>Type:</emphasis> lazy attribute set of raw value</para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/LnL7/nix-darwin/blob/ef56fd8979b5f4e800c4716f62076e00600b1172/">
       >     15                &lt;lib/modules.nix&gt;
       >     16               </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-documentation.enable" xml:id="opt-documentation.enable"><option>documentation.enable</option></term><listitem><para>Whether to install documentation of packages from
       >
       > manual-combined.xml fails to validate
       For full logs, run 'nix log /nix/store/38i5bxw4h8d5ngijf9j6pbqvfin5vcz5-darwin-manual-combined.drv'.
error: 1 dependencies of derivation '/nix/store/pxy9rw964rsmlrd5ab26iqrdhh6gz996-darwin-manpages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jccwswlfp1k8m2zmd9l7dqalcmsqclz1-darwin-manual-html.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1caq3s3xdpy7zp49k8ky7x126p7g2nmq-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nf85fcnmciky8d2na8yinlcn0b0qbdc0-darwin-system-22.11.20221018.5c77b29+darwin4.ef56fd8.drv' failed to build
```
### Additional context
I'm using nix flakes to manage my local configuration. I'm using `github:NixOS/nixpkgs/nixpkgs-unstable` channel in most cases. Rest of the steps are in the reproduce section

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
warning: Nix search path entry '/nix/store/nfnv71kd0559a68d6vxqgcris30kdjm0-source' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196651
