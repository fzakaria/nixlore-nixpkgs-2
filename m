From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Sun, 09 Apr 2023 19:37:55 +0000
Message-ID: <225441.c1501198743@nixpkgs.nixlore.dev>
In-Reply-To: <225441@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#issuecomment-1501198743
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume that the `aligned_alloc` in question is this (one of these) function(s) wrapped in a bunch of ifdefs: https://github.com/mreineck/pocketfft/blame/076cb3d2536b7c5d0629093ad886e10ac05f3623/pocketfft_hdronly.h#L156

Updating pytorch -> updating submodules -> maybe some ifdefs have changed? E.g. this is from 2 months ago: https://github.com/mreineck/pocketfft/commit/5fb931a048d4ed6e2be304bbfb608f655f3da6bf. Although it always had the mingw32 term, it seems. Also cf the related change from October: https://github.com/mreineck/pocketfft/commit/764893f3f232d778608025d1256a1c814ce0139e. Also doesn't explain why aarch64 builds fine
