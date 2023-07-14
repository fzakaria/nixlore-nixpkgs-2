From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 05:42:29 +0000
Message-ID: <243367.c1635305694@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635305694
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds `build2` and `bdep` gets past its original error. I had to make two changes that could use a second pair of eyes:

1. In `bootstrap.nix`, the setup hook is at `$out/nix-support/setup-hook` while it's at `$dev/nix-support/setup-hook` in the main derivation.

2. I added `-fuse-ld=lld` to `config.cc.loptions` instead of `config.cc.coptions` since I got a lot of warnings otherwise.

I currently do see these warnings when building `bdep`, not sure if they are relevant:

```
ld64.lld: warning: ignoring unknown argument: -headerpad_max_install_names
ld64.lld: warning: ignoring unknown argument: -platform_version
ld64.lld: warning: ignoring unknown argument: -no_uuid
ld64.lld: warning: -sdk_version is required when emitting min version load command.  Setting sdk version to match provided min version
```
