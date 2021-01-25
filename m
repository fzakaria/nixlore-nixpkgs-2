From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 25 Jan 2021 10:55:36 +0000
Message-ID: <105026.c766732107@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-766732107
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Status Update and Change Summary

I recently pushed a large rebase. For reference and comparison, the old version is tagged on my repo as [`apple-silicon-3`](https://github.com/thefloweringash/nixpkgs/tree/apple-silicon-3).

### Changes

Comapared to the previous branch, the contents are mostly just squashed to make things a coherent story, with one notable exception.

As @angerman pointed out, the upstream tools (`strip`, `install_name_tool`) maintain a correct ad-hoc code signature. Instead of fixing the signature at the end in a hook, we can make sure than everything preserves (actually recreates) valid signatures. I've added this logic as wrappers in `bintools-wrapper`, still using my code signing utility. If we apply this logic to all places in nixpkgs that modify binaries (like ), we shouldn't need the hook, and will also avoid fixup phase ordering problems (like #110639). As such, I've removed the usage of the fixup hook.

There were some conflicts around `appleSdkVersion` and `-macosx_version_min` flags. As noted in the [comment above](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751314757) the `-macosx_version_min` change was reverted in #103053, which prevents python3 from building in this branch. For now I've added it back but only targetting aarch64-darwin. This will prevent ruby from building, so we haven't seen the last of this unfortunately.

The `appleSdkVersion` property was also removed in #110140, which created a conflict with @matthewbauer's changes. Can you take a look and see if what I have done is sensible?

### Status

The test setup I have was looking very promising for the current state of changes. I've been making sure that the following routes build:

With no changes to bootstrap tools:

- x86_64 native hello
- x86_64 native hello with regenerated bootstrap tools
- aarch64 native hello with cross compiled bootstrap tools

And with the bootstrap tools from my s3 bucket:

- aarch64 native hello
- aarch64 native hello with regenerated bootstrap tools

Then I rebased onto staging and the issues with cmake and findutils noted in comments (https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-766157037, https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-766166352) above appeared. I haven't looked at them yet.

The other blocking issue is the bootstrap tools generation. For testing they're loaded from an s3 bucket. They're part of the chain of trust and should be treated carefully. The easy way is to use a hydra build, so I'll look at adding a cross compiled job for them.

I also notice something's trying to evaluate `darwinArch.i686`, and this is causing the ofborg eval to fail.

TL;DR: blocking issues:
 - [ ] make the above tests pass on current staging
 - [ ] trusted bootstrap tools
 - [ ] ofborg eval
