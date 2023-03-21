From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dmenu-rs fails to build on NixOS 23.05
Date: Tue, 21 Mar 2023 22:48:42 +0000
Message-ID: <222351.c1478695321@nixpkgs.nixlore.dev>
In-Reply-To: <222351@nixpkgs.nixlore.dev>
References: <222351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222351#issuecomment-1478695321
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sogreatandpowerfull. Thanks for filing this issue.

I haven't had time to look into this yet, but `dmenu-rs` builds successfully on my personal host, which uses NixOS 22.11.

```bash
sudo nix-channel --list
```
```
home-manager https://github.com/nix-community/home-manager/archive/release-22.11.tar.gz
nixos https://nixos.org/channels/nixos-22.11
```

Perhaps dropping down to NixOS 22.11 will work for you, so I wanted to at least mention it as a potential option.

However, I expect there's a reason you're using 23.05.

Given the `unlink` error, my first thought is that the cargo vendoring functions in nixpkgs have changed between 22.11 and 23.05 such that vendored dependencies are no longer symlinked into the `/build/cargo-vendor-dir` directory but are instead copied or otherwise placed there as actual directories. See https://github.com/NixOS/nixpkgs/pull/200977/files#diff-ef477e2f90602bd0aab4d651c310dd6ff8066ae659c2e46ff711f8583d62b112R66 for the line that appears to be causing the issue. A potential fix might be to update this line to instead remove the directory with `rmdir` or some other unix command that will work in both the symlink and directory case. There may also be better fixes that involve working with the [upstream project][1] directly to remove the problematic XCB dependency directly, but this would be more involved.

But this is just a theory I haven't looked into yet.

Here are some additional details about my system, where the `dmenu-rs` build works, so that you can compare them with yours if you'd like to look into the issue yourself.

```bash
uname -a
```
```
Linux berrio 5.15.81 #1-NixOS SMP Fri Dec 2 16:41:12 UTC 2022 x86_64 GNU/Linux
```

Otherwise, I'll probably have some time over the next week to look into it.

[1]: https://github.com/Shizcow/dmenu-rs
