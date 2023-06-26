From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucx: enableCuda in an overlay causes infinite recursion
Date: Mon, 26 Jun 2023 21:59:36 +0000
Message-ID: <239182.c1608375302@nixpkgs.nixlore.dev>
In-Reply-To: <239182@nixpkgs.nixlore.dev>
References: <239182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239182#issuecomment-1608375302
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary work-around is to update the overlays like so:

```
        cudaPackages = prev.cudaPackages.overrideScope' (fin: pre: {
          cudatoolkit = pre.cudatoolkit.override { ucx = final.ucx.override { enableCuda = false; }; };
        });


        ucx = prev.ucx.override {
          enableCuda = true;
        };
```
Mid-term, we can update `ucx` to use the redist packages.
The longer-term solution is to deprecate `cudaPackages.cudatoolkit` since it's a bootstrap nightmare
