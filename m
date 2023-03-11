From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Sat, 11 Mar 2023 06:01:13 +0000
Message-ID: <220586.c1464836783@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1464836783
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela can you test if https://github.com/NixOS/nixpkgs/pull/220609 fixes the problem?

To be honest, including the `cudaSupport` argument for `torchvision` was a mistake in the first place -- it should (must?) use whatever `torch` was built with, so it should be inherit directly.
