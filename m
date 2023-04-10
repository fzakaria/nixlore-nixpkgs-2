From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Mon, 10 Apr 2023 22:17:51 +0000
Message-ID: <225441.c1502403177@nixpkgs.nixlore.dev>
In-Reply-To: <225441@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#issuecomment-1502403177
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I presume that the `aligned_alloc` in question is this (one of these) function(s) wrapped in a bunch of ifdefs: https://github.com/mreineck/pocketfft/blame/076cb3d2536b7c5d0629093ad886e10ac05f3623/pocketfft_hdronly.h#L156
> 
> Updating pytorch -> updating submodules -> maybe some ifdefs have changed? E.g. this is from 2 months ago: [mreineck/pocketfft@5fb931a](https://github.com/mreineck/pocketfft/commit/5fb931a048d4ed6e2be304bbfb608f655f3da6bf). Although it always had the mingw32 term, it seems. Also cf the related change from October: [mreineck/pocketfft@764893f](https://github.com/mreineck/pocketfft/commit/764893f3f232d778608025d1256a1c814ce0139e). Also doesn't explain why aarch64 builds fine

This issue seems to be specific to [nixpkgs](https://github.com/NixOS/nixpkgs/blob/a6c2a73e14546acabab93605bbbccaaacf2523a3/pkgs/development/compilers/gcc/common/pre-configure.nix#L52-L82)

I see a fix https://github.com/NixOS/nixpkgs/blob/a6c2a73e14546acabab93605bbbccaaacf2523a3/pkgs/applications/networking/browsers/ladybird/default.nix#L54-L58

Or another is to [force taking the false branch that add a fallback](https://github.com/NixOS/nixpkgs/pull/225646).
