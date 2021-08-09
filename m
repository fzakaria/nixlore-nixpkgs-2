From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: fix build on aarch64-darwin
Date: Mon, 09 Aug 2021 11:36:16 +0000
Message-ID: <132273.c895151628@nixpkgs.nixlore.dev>
In-Reply-To: <132273@nixpkgs.nixlore.dev>
References: <132273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132273#issuecomment-895151628
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running a build for me @happysalada! I pulled out an old intel Mac and was able to do some more diagnoses. First to get past the linking error, I added `"-DUSE_LD_GOLD=OFF"` to cmakeFlags. That revealed that `darwin.usr-include` isn't the same as `darwin.apple_sdk.sdk` on x86-64, and is missing the `proc_pid_rusage` definition we are looking for. To explain the discrepency I dug into `usr-include`, which turns out pulls it's headers from `stdenv`. The purpose of the [original snippet](https://github.com/NixOS/nixpkgs/blob/a66d9f9b000f7ddf07d0a5ed1d729a1f36c179c6/pkgs/development/libraries/webkitgtk/default.nix#L180) that required the sdk was because this method didn't exist in `stdenv`! It seems that this workaround is no longer required in the `stdenv` shipped on aarch64. To test my hypothesis, I commented out the snippet on my aarch64 machine and was still able to build webkit. It seems like the actual solution might be to only build in this workaround on x86-64.
