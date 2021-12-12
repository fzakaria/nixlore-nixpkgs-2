From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.6 -> 4.8
Date: Sun, 12 Dec 2021 02:02:13 +0000
Message-ID: <150356.c991820624@nixpkgs.nixlore.dev>
In-Reply-To: <150356@nixpkgs.nixlore.dev>
References: <150356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150356#issuecomment-991820624
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are hints in GNUcash code that the `make check` doesn't define its prereqs, so users are expected to assure the prereqs were already built:

https://github.com/Gnucash/gnucash/blob/4.8/CMakeLists.txt#L627-L630

Looking back in the code, those prereqs _used to be_ defined:

https://github.com/Gnucash/gnucash/commit/0031478d86a4bd6cf63a73dd74929488643dc406#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR425-R433

I ended up using check failures to figure out what was needed, and added them individually to be built during preCheck:

https://github.com/StephenWithPH/nixpkgs/commit/0a10aebae5998af7a7729834753c6229b19de216#diff-1ae4c5ca3a2632b6181ba79a6df02c5d0eb6f6bf4a0f0d5f9d0d3790fe84519cR76
