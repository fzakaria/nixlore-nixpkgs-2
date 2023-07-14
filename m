From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 06:21:29 +0000
Message-ID: <243367.c1635339750@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635339750
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. In `bootstrap.nix`, the setup hook is at `$out/nix-support/setup-hook` while it's at `$dev/nix-support/setup-hook` in the main derivation.

The bootstrap derivation only has one output while the actual build also has a `dev` output. The `dev` output is where the setup hook will be put, so it has to be modified there.

> 2. I added -fuse-ld=lld to config.cc.loptions instead of config.cc.coptions since I got a lot of warnings otherwise

I thought I tried that, but I might have done something wrong. I agree with this change.

> I currently do see these warnings when building bdep, not sure if they are relevant:
> ```
> ld64.lld: warning: ignoring unknown argument: -headerpad_max_install_names
> ld64.lld: warning: ignoring unknown argument: -platform_version
> ld64.lld: warning: ignoring unknown argument: -no_uuid
> ld64.lld: warning: -sdk_version is required when emitting min version load command.  Setting sdk version to match provided min version
> ```

`-headerpad_max_install_names` was added in LLVM 12. It adds extra padding to make sure `install_name_tool` will work on the resulting binary. lld has different behavior than ld64 (see https://github.com/llvm/llvm-project/issues/53550).

`-no_uuid` is unimplemented in lld. Newer show a message saying as much. The UUID is supposed to be deterministic, so the lack of support should be harmless. It arguably should be included even when linking with ld64 (see https://github.com/NixOS/nixpkgs/issues/178366).

`-platform_version` was implemented in LLVM 12. It sets the deployment target.

`-sdk_version` does something similar to `-platform_version` but doesn’t let you specify the platform (e.g., macos, ios, etc).
