From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] go: upgrade bootstrap to 1.18
Date: Tue, 11 Jul 2023 00:57:41 +0000
Message-ID: <241776.c1629936419@nixpkgs.nixlore.dev>
In-Reply-To: <241776@nixpkgs.nixlore.dev>
References: <241776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241776#issuecomment-1629936419
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has strong "checking a box" feels for me. I looked at a couple of the 9.8'ers and I am pretty sure they aren't applicable to any of the code in the Go tree..

Honestly yeah a bit of anxiety from having those listed in my `vulnix --system` result pushed me to propose this PR more so than an exploitable vulnerability. UnU

As for why 1.18 that is the minimum version still supported on Nix and recently EOLed so that major version wont be updating often. (Different from 1.19/1.20 still receiving patch releases)

> I also wanted to change bootstrap version but I stopped after reading https://github.com/golang/go/issues/44505

I would say that is no longer applicable since 1.18 is EOL (and would hope most issues were fixed) + self bootstrapping of go upstream has stronger assurance requirements (trusting trust) than nix binary bootstrapping not part of stdenv (trusted binary to compile the upstream compiler that is not further used to keep bootstrapping)
