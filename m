From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Sun, 09 Apr 2023 00:46:00 +0000
Message-ID: <221413.c1501008568@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1501008568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it's awesome that this PR fixed the musl-is-always-static assumption.  But... 

> This reverts commit [c2eaaae](https://github.com/NixOS/nixpkgs/commit/c2eaaae50d66a933e38256bdf5a3ae43430592a3) ("cargoSetupHook: pass host config flags") (#198311), and implements the compiler patching approach instead, as originally proposed in #190796.

It looks like this PR reverted c2eaaae on all platforms but only "implement(ed) the compiler patching approach instead" on `isMusl && !isStatic`.

Specifically, I'm having a hard time figuring out how to rebase https://github.com/NixOS/nixpkgs/pull/211868 past this commit.  Where is [`rustFlagsFor stdenv.`**`build`**`Platform`](https://github.com/NixOS/nixpkgs/pull/211868/files#diff-2a79b4186adc4c3de92060336b2905dee2645d53964ca4dd9bdc22ee409d3a61R113) supposed to go?

For the time being I've put a partial revert of 470e6130b347c5aabc63cd6600ba78fa909e8e2a into #211868 but hopefully there is a less radical way to get things done there.
