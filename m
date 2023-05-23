From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Tue, 23 May 2023 09:49:08 +0000
Message-ID: <232861.c1558937078@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1558937078
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI Rust drivers are likely to start showing up in 6.5 or 6.6, so unless the bindgen version requirements are going to relax _very_ soon, we're going to want Rust enabled by default even with the requirements for special versions.  There's not a lot of time until then, and I don't expect much to change, so we might as well start working towards having Rust enabled by default now.  There's no point making everybody that wants to use it write the same code out of tree.

We should revisit https://github.com/NixOS/nixpkgs/pull/179581 and introduce a package for whatever bindgen version is currently required by Linux, and then have the Linux build enable Rust by default.
