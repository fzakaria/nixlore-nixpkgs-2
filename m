From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: voms-clients
Date: Sun, 24 Jul 2022 10:25:27 +0000
Message-ID: <181134.c1193289059@nixpkgs.nixlore.dev>
In-Reply-To: <181134@nixpkgs.nixlore.dev>
References: <181134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181134#issuecomment-1193289059
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ShamrockLee Is there any testing infrastructure to validate the binaries?

The way of testing would be similar to that of `voms`. I personally test it on CERN LXPLUS with nix-portable and with environment variable `NP_LOCATION="$TMPDIR"`. This requires a CERN account and access to CERN GRID. The use case of this package on LXPLUS is to create / query / destroy the GRID certificate. I haven't figured out a way to test it without those permissions, but `voms-proxy-init --help` should work anyway.

BTW, users would need to have a symlink at `$out/etc` to a specified location, preferably default to `/etc`. The original `$out/etc` content should move to `$out/etc.orig`. This is also implemented when packaging `voms`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/voms/default.nix#L71-L73
