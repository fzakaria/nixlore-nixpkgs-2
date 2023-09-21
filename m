From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 17:01:44 +0000
Message-ID: <256472.c1729968585@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729968585
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as far as I can see there are at least 2 ways forward from here:
1. I accept [its maintainer's offer] and take up maintainership of the `sudo` drv in addition to the `sudo` module;
2. whatever issue in communication between delroth and I is resolved, I continue to maintain the `sudo` module and care for compatibility with both implementations;
3. as @mkg20001 started in #256491, we use similar-but-divergent modules for `sudo` and `sudo-rs`, and maybe unify them again later.

Obviously, in all case cross compilation needs to be fixed.  

As I stated before, I am not in favour of (3) because it will be burdensome for users:
- extent nixos modules inject extra configuration in `security.sudo` (rules or `extraConfig`) so either:
  - users would have to manually duplicate what the modules they use already do;
  - those modules would have to set things under both `security.sudo` and `security.sudo-rs`, causing confusion for users when a module doesn't do that;
  - or the `sudo-rs` module reads from `security.sudo.*`, so both modules are still coupled in the end. 
- the future removal of `sudo-rs`' module (if it happens at all) would be a breaking change for its users.

As (2) seems currently intractable, as said above I am fine with going on with (1) and accepting responsibility for the `sudo` drv.

[its maintainer's offer]: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1721312629
