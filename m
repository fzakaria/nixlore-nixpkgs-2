From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval of nixpkgs fails (flakes)
Date: Wed, 11 Jan 2023 21:05:12 +0000
Message-ID: <97176.c1379482726@nixpkgs.nixlore.dev>
In-Reply-To: <97176@nixpkgs.nixlore.dev>
References: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176#issuecomment-1379482726
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue here, just trying to print out my effective `systemPackages` to make sure some modifications are working as expected.

Very glad to find this thread; based on the error message I never would have thought to try `--raw` or `--json`.

```console
$ nix eval .#nixosConfigurations.myserver.config.environment.systemPackages
error: anonymous function at /nix/store/dm20s7dq5vbwimbxj4a0w3qmpad0366w-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

       at /nix/store/dm20s7dq5vbwimbxj4a0w3qmpad0366w-source/pkgs/build-support/fetchpatch/default.nix:28:1:

           27| in
           28| lib.throwIfNot (excludes == [] || includes == [])
             | ^
           29|   "fetchpatch: cannot use excludes and includes simultaneously"
(use '--show-trace' to show detailed location information)
$ nix eval --raw .#nixosConfigurations.myserver.config.environment.systemPackages
error: cannot coerce a list to a string
$ nix eval --json .#nixosConfigurations.myserver.config.environment.systemPackages | jq | head
[
  "/nix/store/wigb751mbhjqzci3bx4vbiqfki4wp8w1-fd-8.5.3",
  "/nix/store/pndr3yb60iqx4igydv2irxi6s6y8rbvb-gawk-5.1.1",
  "/nix/store/q1i8hccfgx0al5jhx5n610jwwqa3jijx-git-2.38.1",
  "/nix/store/lw53gl1hmrsv048aisxcgiqc8mzfs62l-lsof-4.96.4",
  "/nix/store/lrkgkbk1qsj1z842hb59x2g87q26yj7x-neovim-0.8.1",
  "/nix/store/vq7s5a30888r65avlj1gpjkmk3c5gplc-nixpkgs-fmt-1.3.0",
  "/nix/store/65cp4izx3bllnwqn7c7dhrq9h9gmjkal-python3-3.10.9",
  "/nix/store/mh55rivqbgycymfwri14qnfhhpqrcsvz-tmux-3.3a",
  "/nix/store/mkix5z93msnm7ax8mq6b6k4qsqrmh0mj-wget-1.21.3",
```
