From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Thu, 10 Aug 2023 17:10:28 +0000
Message-ID: <248206.c1673598821@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1673598821
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/simavr/setup-hook-darwin.sh
> Because it’s getting called from a Darwin stdenv, avr-gcc will pick up on
> Darwin-specific flags, and it will barf and die on -iframework in
> particular. Strip them out, so simavr can compile its test firmware.


flag possibly coming from https://github.com/NixOS/nixpkgs/blob/191539342a8ea9c3dba5b66972b3907abd099d28/pkgs/build-support/cc-wrapper/setup-hook.sh#L75-L77

maybe should be behind a `stdenv.targetPlatform.isDarwin`
