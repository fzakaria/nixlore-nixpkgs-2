From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Wed, 02 Nov 2022 21:31:06 +0000
Message-ID: <198991.c1301310564@nixpkgs.nixlore.dev>
In-Reply-To: <198991@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#issuecomment-1301310564
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac thanks for the detailed answer. 

> I am strongly against calling this setting `nerdctl`

Totally agree, I didn't think much about the name. `rootless` is for sure a better name.

About the closure size, I wasn't sure about it, I added the dependencies to the `nerdctl` package because it feels wrong to distribute `nerdctl` without those dependencies. I mean, the current `nerdctl` command in nixpkgs is quite useless, it can't do anything (or I'm missing something here?) Also, even if we can build nerdctl in other platforms, does it makes sense if containerd builds only on linux? But no strong opinions here, I also like your `containerd-rootless` approach.

The only thing left is the buildkit part. We can have it separate, but I'd like to enable it by default. If we set `contanerd.rootless.enable = true`, buildkit is enabled, but with an option to disable it.

Other than that, how do you want to proceed?  Your changes make a lot of sense to me. I see 2 options: 

- You could take over and create a new PR, closing this one
- I can incorporate your changes here

Both options are ok with me, if you have time to work on this, option 1 will probably be faster.
