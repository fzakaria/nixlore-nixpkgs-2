From: "klchen0112" <klchen0112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin pkgs
Date: Fri, 26 Jan 2024 13:26:08 +0000
Message-ID: <248090.c1912065616@nixpkgs.nixlore.dev>
In-Reply-To: <248090@nixpkgs.nixlore.dev>
References: <248090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248090#issuecomment-1912065616
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi, so I just released ( was reviewing one of PRs) that there are 3 PRs releated to adding logseq darwin
> 
> #268249 #248090 #191091
> 
> can I ask you to collaborate on a new PR ? feel free to reach out for help
> 
> looking forward on getting this merged !

I'm willing to do this. But threre are some questions. 

1. It's necessary to use makeWrapper in darwin? [#268249](https://github.com/NixOS/nixpkgs/pull/268249)
2. For linux, I think this is enough.  [#248090](https://github.com/NixOS/nixpkgs/pull/248090) add `curl expat openssl zlib` in buildinputs
```nix
nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
buildInputs = [ stdenv.cc.cc];
```
3. `runHook preInstall` and `runHook postInstall` should be added for darwin build?
