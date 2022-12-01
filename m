From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Thu, 01 Dec 2022 09:27:45 +0000
Message-ID: <202772.c1333473432@nixpkgs.nixlore.dev>
In-Reply-To: <202772@nixpkgs.nixlore.dev>
References: <202772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202772#issuecomment-1333473432
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openssl-dir patch's are broken and seem to not be needed anymore required (upstream patchsets reflect this). The larger issue is that 3.1.3 builds with some references to `/build/source` remaining (seems to be libraries in `./lib/ruby/3.1.0/x86_64-linux`). I've identified the breaking upstream commit to be `8e74bfb641096f39f8eb22961f7aadf89ab741cf`. This commit changes from building under miniruby to bootstrapruby if possible.

I'm still working through how to fix it; it may be a patch or change to the derivation.  It might also be better to just correct the issue in the fixupPhase... or it could be a bug in the patchelf/shrink process.

For reference, here's the first broken binary Nix sees and exits at:

```
$ patchelf --print-rpath /nix/store/pr2f6735y5zv8d0kxrakzp8969zayz5r-ruby-3.1.3/lib/ruby/3.1.0/x86_64-linux/enc/windows_1257.so
/build/source:/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib
```
