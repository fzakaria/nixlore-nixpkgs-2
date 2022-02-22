From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Tue, 22 Feb 2022 06:31:03 +0000
Message-ID: <118481.c1047468717@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-1047468717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in your case the issue is rather that what nix assumes to be `<nixpkgs>` doesn't exist, namely the `/nix/nixpkgs` directory,

Unfortunately that is not the issue; I copied (git clone) /nix/nixpkgs from the machine which built nix to the machine on which I'm running it.
```
$ ls /nix/nixpkgs/lib/strings.nix
/nix/nixpkgs/lib/strings.nix
```
The path /nix/nixpkgs is getting picked up from ~/.nix-defexpr/default.nix, which I deliberately set.  I tried removing that file and indicating the location of nixpkgs manually, and got the same error:
```
$ /nix/store/la7rzvxm7wgwqjqz397lrmbgbkwfl653-nix-static-mips64el-unknown-linux-musl-2.3.16/bin/nix-env -f /nix/nixpkgs/ -iA hello
error: attribute 'unsafeDiscardStringContext' missing, at /nix/nixpkgs/lib/strings.nix:442:13
(use '--show-trace' to show detailed location information)
```
I'm quite sure something is wonky with the binary that is being built, rather than the environment in which it is running.
