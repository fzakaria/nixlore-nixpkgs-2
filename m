From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 20 Jul 2023 08:34:50 +0000
Message-ID: <225912.c1643509192@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1643509192
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I created a NixOS module flake [here](https://github.com/ogoid/nixos-expose-cuda) anyway

🎉

> The sandbox doesn't include access to symlink targets due to any security/performance concerns, or is this a feature it should have?

Not even that, I'd say recursive resolution of symlinks would be non-trivial extra work and potentially surprising behaviour on the sandbox's part, which is a good enough reason not to have it?

> Nix's sandboxed builds forbids access to some files necessary for CUDA applications ... Hopefully this will not be necessary in the future

Hiding the hardware by default really is more of a feature. Many builds do auto-detect cuda capabilities and behave differently depending on the results

> I also prefer this to be available from the main repo

I updated the issue description to reflect how I think this could be merged in nixpkgs in smaller steps. I thought I'd work on this issue myself this week, but I lag behind the schedule and now won't be able to act on this until August. I'd be happy if kept going with your work and got it accepted upstream
