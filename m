From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Sun, 10 Apr 2022 08:03:48 +0000
Message-ID: <168071.c1094212560@nixpkgs.nixlore.dev>
In-Reply-To: <168071@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#issuecomment-1094212560
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the apws-as-calibre-wants-to-build-it failure to ac90f4238934a643f1858855223a59c525c97828, using this command: `nix-build --no-out-link -E '(import ./. {}).python3Packages.apsw.overrideAttrs(_:{setupPyBuildFlags=["--enable=load_extension"];})'`

So pytest is definitely related.  Wish I could say anything more intelligent. :/
