From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Sat, 25 Mar 2023 23:32:53 +0000
Message-ID: <222323.c1483947094@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1483947094
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried cross-compiling texlive.bin.core for aarch64-linux on x86_64-linux, which fails ([log](https://gist.github.com/apfelkuchen6/9df2eee678428c897a5f0599f7e339e9)). It also fails on the previous commit a53bfc01dc0e3584f72d169477fbe2c86cc41dbe ([log](https://gist.github.com/apfelkuchen6/3e762f30dfc54b8cb4e09064c2e6d3b7)), but far later in the build. It works with 22.11 (texlive-2021).
Edit: core-big (luajittex) doesn't cross-compile on 22.11 either

Fixing cross compilation really is a separate issue, but this appears to make it worse. Maybe don't use the shellscript when cross-compiling?

I'm not really sure how much people even care about cross-compiling texlive. There are various cross fixes sprinkled around in `bin.nix`, suggesting that people somewhat care, but on the other hand combining doesn't work without emulator (and as far as I can tell has never worked).

(the tests build on x86_64-linux for x86_64-linux on my machine though, no idea what the problem with @ofborg is)
