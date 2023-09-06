From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Wed, 06 Sep 2023 21:33:46 +0000
Message-ID: <253717.c1709157031@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1709157031
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the log of the build failure:
```nix
warning: variable does not need to be mutable
    --> src/people.rs:1012:17
     |
1012 |             let mut person = elem.value_mut();
     |                 ----^^^^^^
     |                 |
     |                 help: remove this `mut`
     |
     = note: `#[warn(unused_mut)]` on by default

warning: variable does not need to be mutable
   --> src/people.rs:983:17
    |
983 |             let mut person = elem.value_mut();
    |                 ----^^^^^^
    |                 |
    |                 help: remove this `mut`

warning: variable does not need to be mutable
   --> src/ui/feed/note/mod.rs:717:9
    |
717 |     let mut style = ui.style_mut();
    |         ----^^^^^
    |         |
    |         help: remove this `mut`

warning: `gossip` (bin "gossip") generated 3 warnings (run `cargo fix --bin "gossip"` to apply 3 suggestions)
    Finished release [optimized] target(s) in 5m 28s
Executing cargoInstallPostBuildHook
cp: missing destination file operand after 'target/x86_64-unknown-linux-gnu/release-tmp/'
Try 'cp --help' for more information.
```
