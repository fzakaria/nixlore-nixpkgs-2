From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sun, 16 Aug 2020 12:19:07 +0000
Message-ID: <95425.c674519683@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674519683
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I ended up  consolidating all my confix (nixos/nixpkgs) to use a single  channel and this went away. As a stab in the dark, I think this might be due to the shell (in my case fish) being linked with one version of glibc, and the executable with another. On exec() the linker might consider the already loaded glibc as fine, resulting in haskell-language-server being dynamically linked with a different version of glibc it was built against.
