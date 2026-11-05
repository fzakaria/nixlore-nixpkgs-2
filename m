From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: redist packages lack .override
Date: Thu, 05 Nov 2026 04:58:31 +0000
Message-ID: <244082.c6650091870@nixpkgs.nixlore.dev>
In-Reply-To: <244082@nixpkgs.nixlore.dev>
References: <244082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244082#issuecomment-6650091870
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but I think this is solved on master

```bash
$ nix-instantiate --eval -E '(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).cudaPackages.cuda_cudart ? override'
true
```
