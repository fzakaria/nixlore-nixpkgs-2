From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 10 Sep 2022 18:08:29 +0000
Message-ID: <189977.c1242779046@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1242779046
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mpv builds, with only small changes: https://github.com/stephank/nixpkgs/commit/e4566d271ccbd2d94fbc78bb39f66de9184d5eae. Not part of this PR, think it's better to do it separately later? (EDIT: Also not sure what functionality to actually check at run-time. Never used mpv before myself.)
- SwiftPM now propagates `vtool` as a native input. This was the last remaining tool that was causing prompts to install Command-Line Tools when using SwiftPM in a nix shell.
- I've been testing the recent changes on aarch64-darwin, and have kicked off a build on x86_64-darwin to verify.
