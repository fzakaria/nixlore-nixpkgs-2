From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.2.26 -> 0.2.27
Date: Wed, 19 Jan 2022 08:52:52 +0000
Message-ID: <155547.c1016214881@nixpkgs.nixlore.dev>
In-Reply-To: <155547@nixpkgs.nixlore.dev>
References: <155547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155547#issuecomment-1016214881
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run `nixpkgs-review pr 155547`, then inside the nix-shell run `cd nixpkgs && nix-build -A python39Packages.objax` then build succeeds... How is this possible? cc @Mic92 

Here's the gist with the successful build log inside the nixpkgs-review shell: https://gist.github.com/samuela/330f6b3cf8ea0f239f47aeafe902dead.

The failure when running `nixpkgs-review` looks like
```
builder for '/nix/store/j0kfq9m5f9hxn2whri5rq76ak1lqs8vm-python3.10-objax-1.4.0.drv' failed with exit code 1; last 10 log lines:
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./objax-1.4.0-py3-none-any.whl
  Requirement already satisfied: pillow in /nix/store/2qwn6kirg6jrmgpff0agjb6021z8x3xb-python3.10-Pillow-8.4.0/lib/python3.10/site-packages (from objax==1.4.0) (8.4.0)
  Requirement already satisfied: parameterized in /nix/store/xg9gpknhkl5b46yyrygwa1rg19k3y4j8-python3.10-parameterized-0.8.1/lib/python3.10/site-packages (from objax==1.4.0) (0.8.1)
  ERROR: Could not find a version that satisfies the requirement tensorboard>=2.3.0 (from objax) (from versions: none)
  ERROR: No matching distribution found for tensorboard>=2.3.0
```
