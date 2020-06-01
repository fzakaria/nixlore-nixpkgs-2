From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Mon, 01 Jun 2020 21:50:56 +0000
Message-ID: <89270.c637132872@nixpkgs.nixlore.dev>
In-Reply-To: <89270@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#issuecomment-637132872
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger sorry for the delay in following up with the prior one. I've followed opened up the following upstream bug reports with respect to a variety of issues that are tripping up in nix

* test12806 breaks later exception handling tests (JuliaLang/julia#34579)
* keywordargs test breaks precompile test set (JuliaLang/julia#34921)
* REPL completions is broken by shared global state (JuliaLang/julia#32377)
* SIGINT stress test has issues (JuliaLang/julia#28580)

I also discovered you need to set HOME and USER to something reasonable or a bunch of tests break

```nix
preCheck = ''
  HOME=$NIX_BUILD_TOP
  USER=$(whoami)
  JULIA_CPU_THREADS=''${NIX_BUILD_CORES:-1}
''
```
