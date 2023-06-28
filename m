From: "mgurlitz" <mgurlitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Wed, 28 Jun 2023 14:32:58 +0000
Message-ID: <239424.c1611540248@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1611540248
X-GitHub-Login: mgurlitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `git bisect` to identify https://github.com/NixOS/nixpkgs/pull/223861 as the possible breaking change, and as you noticed avidemux seems to be expecting the missing library in its lib64 directory.

I'm not sure how to fix the derivation, but setting `LD_LIBRARY_PATH` to  /nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1/lib/ should work. For example: `LD_LIBRARY_PATH=$(dirname $(readlink -f $(which avidemux)))/../lib/ avidemux`
