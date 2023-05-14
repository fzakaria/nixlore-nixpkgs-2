From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sun, 14 May 2023 08:36:33 +0000
Message-ID: <231537.c1546841982@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-1546841982
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to ping the actual GHC maintainers on such issues!

I agree that cross compiling GHC and using it as part of a stdenv bootstrap-esque solution is probably the best bet for the future, especially since GHC upstream has rather opted to get rid of troublesome platforms than continue to maintain CI support in the past (see also #193058). Cross compiling GHC is not yet supported and would be an investment in the past sadly, since it has apparently regressed in 9.6 (with no news since). More details on this here: https://github.com/NixOS/nixpkgs/issues/193058#issuecomment-1266938098
