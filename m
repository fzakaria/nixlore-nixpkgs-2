From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 15:14:51 +0000
Message-ID: <115083.c790690868@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790690868
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for the the feedback and the snippet. It works like a charm!

I amended my commit to reference `moby-src` from `moby` build.

I tried something like `(import <nixpkgs> { }).forceSystem "x86_64-linux" "x86_64"` which didn't work. Can you explain the difference? I never saw (I guess more the granular?) `localPkgs` and `imagePkgs` before.

I am guessing my next step is to try https://github.com/LnL7/nix-docker#running-as-a-remote-builder to build some custom packages. Didn't have luck with [linuxkit-nix](https://github.com/nix-community/linuxkit-nix) on Big Sur.
