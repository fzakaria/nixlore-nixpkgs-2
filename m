From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Tue, 08 Aug 2023 22:36:50 +0000
Message-ID: <244612.c1670406178@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1670406178
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation was to set a fallback not a default so that reticulate doesn't deviate too much from expected behaviour. If the environment is pure then by definition it is the only python picked up so it works as you wish. We seem to at least agree the interface is right, just need to discuss what priority is reasonable for the bundled python.

I note that with this patch since the python isn't forced, the following works nicely:
```
nix-shell -p R rPackages.reticulate python3Packages.numpy
```
