From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.4.0 -> 0.4.1
Date: Sat, 17 Sep 2022 00:27:17 +0000
Message-ID: <191582.c1249957748@nixpkgs.nixlore.dev>
In-Reply-To: <191582@nixpkgs.nixlore.dev>
References: <191582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191582#issuecomment-1249957748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you want to inject additional Python modules to Meson? It should
be completely self contained. And IMO, the fact that Meson will fall back
to the Python interpreter used to run it is a misfeature:
https://github.com/mesonbuild/meson/pull/9904

If the project’s build definition needs a Python with some modules,
injecting it in the project’s Nix expression is the correct approach.

On Sat, 17 Sept 2022 at 02:18, Robert Scott ***@***.***>
wrote:

> Description of changes
>
> https://nvd.nist.gov/vuln/detail/CVE-2022-36039
> https://nvd.nist.gov/vuln/detail/CVE-2022-36040
> https://nvd.nist.gov/vuln/detail/CVE-2022-36041
> https://nvd.nist.gov/vuln/detail/CVE-2022-36042
> https://nvd.nist.gov/vuln/detail/CVE-2022-36043
> https://nvd.nist.gov/vuln/detail/CVE-2022-36044
>
> Bump needed new build-time dependency pyyaml for use with meson. Added
> python3 passthru to meson so I could be sure I was getting pyyaml from
> the right python (cc @jtojnar <https://github.com/jtojnar> @AndersonTorres
> <https://github.com/AndersonTorres>). The previous python3.withPackages
> construct here seemed to be completely ignored by meson so I removed it.
> Slight surprised nobody in nixpkgs has come across the need to inject extra
> python dependencies into meson before. meson.override { python3 =
> python3.withPackages ... } also doesn't have the desired effect.
>
> Enabled for darwin while I was at it.
>
> Quite confident I can apply the patches to 22.05 so no auto-backport.
> Things done
>
>    - Built on platform(s)
>       - x86_64-linux
>       - aarch64-linux
>       - x86_64-darwin
>       - aarch64-darwin
>    - For non-Linux: Is sandbox = true set in nix.conf? (See Nix manual
>    <https://nixos.org/manual/nix/stable/command-ref/conf-file.html>)
>    - Tested, as applicable:
>       - NixOS test(s)
>       <https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests>
>       (look inside nixos/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
>       - and/or package tests
>       <https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests>
>       - or, for functions and "core" functionality, tests in lib/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/lib/tests> or
>       pkgs/test <https://github.com/NixOS/nixpkgs/blob/master/pkgs/test>
>       - made sure NixOS tests are linked
>       <https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking>
>       to the relevant packages
>    - Tested compilation of all packages that depend on this change using nix-shell
>    -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes
>    have to be committed, also see nixpkgs-review usage
>    <https://github.com/Mic92/nixpkgs-review#usage>
>    - Tested basic functionality of all binary files (usually in
>    ./result/bin/)
>    - 22.11 Release Notes (or backporting 22.05 Release notes)
>    <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes>
>       - (Package updates) Added a release notes entry if the change is
>       major or breaking
>       - (Module updates) Added a release notes entry if the change is
>       significant
>       - (Module addition) Added a release notes entry if adding a new
>       NixOS module
>       - (Release notes changes) Ran nixos/doc/manual/md-to-db.sh to
>       update generated release notes
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md>.
>
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/191582
> Commit Summary
>
>    - 38f48cf
>    <https://github.com/NixOS/nixpkgs/pull/191582/commits/38f48cfc4f060ddfd4c03187ed3f75b702a114c3>
>    meson: expose python3 in passthru
>    - 577d245
>    <https://github.com/NixOS/nixpkgs/pull/191582/commits/577d2454c2a2d2cf3876a232fd809337e0181ae4>
>    rizin: 0.4.0 -> 0.4.1
>    - fbccc52
>    <https://github.com/NixOS/nixpkgs/pull/191582/commits/fbccc52f83aa9b42894919929d7f2a47fdd1730c>
>    capstone: use fixDarwinDylibNames on darwin
>    - 9c32478
>    <https://github.com/NixOS/nixpkgs/pull/191582/commits/9c3247807970266865bdb2f5c915e200a5397c36>
>    rizin: enable on darwin
>
> File Changes
>
> (3 files <https://github.com/NixOS/nixpkgs/pull/191582/files>)
>
>    - *M* pkgs/development/libraries/capstone/default.nix
>    <https://github.com/NixOS/nixpkgs/pull/191582/files#diff-3a7807ba68418d86939bd811df54eb3fbc758c5d45ea4cc303c4779e225b14d3>
>    (9)
>    - *M* pkgs/development/tools/analysis/rizin/default.nix
>    <https://github.com/NixOS/nixpkgs/pull/191582/files#diff-a5ab80e105992537dae52c79d6068f2b4198c739dc6ebfd0bc259c03a9c222a8>
>    (18)
>    - *M* pkgs/development/tools/build-managers/meson/default.nix
>    <https://github.com/NixOS/nixpkgs/pull/191582/files#diff-f4a18ab9c966d0274b79b396e0f506406ee5fb7d60758f71bc3de9662db8d455>
>    (4)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/191582.patch
>    - https://github.com/NixOS/nixpkgs/pull/191582.diff
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/191582>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY5OR7SR4YTIXCQ6PO3V6UE4RANCNFSM6AAAAAAQOYFXHE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
