From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.1.7 -> 1.2.2, singularity-ce: 3.11.1 -> 3.11.4
Date: Fri, 01 Sep 2023 13:19:31 +0000
Message-ID: <252580.c1702738717@nixpkgs.nixlore.dev>
In-Reply-To: <252580@nixpkgs.nixlore.dev>
References: <252580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252580#issuecomment-1702738717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!

Apptainer 1.1.8 mitigates CVE-2023-30549; let's also backport the security fix. SingularityCE doesn't implement such mitigation, as Sylabs people thinks the vulnerability should be fixed at the Linux kernel side.

We could consider whether to backport Apptainer 1.2.2 or 1.1.9, since 1.2.0 introduces several behavior changes, including

*   Create the current working directory in a container when it doesn't exist. This restores behavior as it was before singularity 3.6.0. As a result, using --no-mount home won't have any effect when running apptainer from a home directory and will require --no-mount home,cwd to avoid mounting that directory.

On August 31, 2023 10:18:29 PM GMT+08:00, "Gaétan Lepage" ***@***.***> wrote:
>## Description of changes
>
>Update singularity and apptainer to their latest versions.
>
>Changelog apptainer: https://github.com/apptainer/apptainer/releases/tag/v1.2.2
>Changelog singularity: https://github.com/sylabs/singularity/releases/tag/v3.11.4
>
>cc @jbedo @ShamrockLee 
>
>## Things done
>
>&lt;!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. --&gt;
>
>- Built on platform(s)
>  - [x] x86_64-linux
>  - [ ] aarch64-linux
>  - [ ] x86_64-darwin
>  - [ ] aarch64-darwin
>- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>- [ ] Tested, as applicable:
>  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
>  - or, for functions and &quot;core&quot; functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
>- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run &quot;nixpkgs-review rev HEAD&quot;`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
>- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
>- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
>  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>  - [ ] (Module updates) Added a release notes entry if the change is significant
>  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
>- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
>
>&lt;!--
>To help with the large amounts of pull requests, we would appreciate your
>reviews of other pull requests, especially simple package updates. Just leave a
>comment describing what you have tested in the relevant package/service.
>Reviewing helps to reduce the average time-to-merge for everyone.
>Thanks a lot if you do!
>
>List of open PRs: https://github.com/NixOS/nixpkgs/pulls
>Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions
>--&gt;
>
>You can view, comment on, or merge this pull request online at:
>
>  https://github.com/NixOS/nixpkgs/pull/252580
>
>-- Commit Summary --
>
>  * apptainer: 1.1.7 -&gt; 1.2.2
>  * singularity-ce: 3.11.1 -&gt; 3.11.4
>
>-- File Changes --
>
>    M pkgs/applications/virtualization/singularity/packages.nix (12)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/252580.patch
>https://github.com/NixOS/nixpkgs/pull/252580.diff
>
