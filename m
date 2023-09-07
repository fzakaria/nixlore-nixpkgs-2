From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs29-macport
Date: Thu, 07 Sep 2023 18:05:06 +0000
Message-ID: <253502.c1710573759@nixpkgs.nixlore.dev>
In-Reply-To: <253502@nixpkgs.nixlore.dev>
References: <253502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253502#issuecomment-1710573759
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is happening because `Carbon/Carbon.h` is still including an old Libsystem, this time from `libgccjit`

I was wrong here. `libgccjit` doesn't propagate Libsystem, it only depends on it. The correct (and baffling) solution is to explicitly inherit llvmPackages_14 from `darwin.apple_sdk_11_0`.
