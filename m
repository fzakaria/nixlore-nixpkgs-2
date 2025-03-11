From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 11 Mar 2025 21:49:56 +0000
Message-ID: <132206.c2715782835@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-2715782835
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SPFabGerman Thank you for the feedback!

1) Yep, I agree with this inconvenience and will think about it. I don’t feel confident with flakes, so I might make some stupid mistakes.
2) I encountered a similar issue. I thought something was wrong with my config. The overlay `nodejs = nodejs-14_x` is needed because the default `nodejs` package in 22.11 and 23.05 is `nodejs-18_x`, and the hooks in `buildNpmPackage` use a [non-overridable](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/build-support/node/build-npm-package/hooks/default.nix) `nodejs` package (which causes build failure). An interesting thing is that nixpkgs-22.11 does not rebuild Node.js with this overlay. Probably, downgrading nixpkgs makes sense.
3) Hmm, I don’t have an Nvidia Tuxedo machine right now :( But it looks like simply adding the `which` command to `PATH` will fix the issue.
4) I can’t reproduce this behavior since I don’t have a machine with an Nvidia dGPU. Could you provide some logs or additional info if available?

I will fix as much as possible soon.
