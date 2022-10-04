From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 22:22:22 +0000
Message-ID: <194479.c1267645161@nixpkgs.nixlore.dev>
In-Reply-To: <194479@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#issuecomment-1267645161
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for your quick review.

> * Is there a reason you chose to merge with the nixos-unstable branch rather than with master?

No, I thought that was the correct way to proceed. To be honest, the CONTRIBUTING guide is not very clear to me, about the workflow around PRs. I do not clearly understand which branch I am supposed to base my changes on, so I created my commits on top of `nixos-unstable` and I chose the same branch as the base one. Please feel free to change the base branch if needed.

> * qutebrowser targets a variety of platforms. Since widevine is only for x86-64, does the platform need to be restricted when widevine is enabled?

That is a great point that I missed. I would prefer not to let other platform users without a solution but it seems that Google does only provide download links for the linux x64 platform. I found a script where someone [harvest the shared libraries from chrome os builds](https://gist.github.com/teacupx/9393507ad6250429707f0318b04f1a3b) and I am not sure that I want to maintain that. I will restrict the platform to x64 for now.
