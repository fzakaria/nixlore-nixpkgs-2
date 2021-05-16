From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 16 May 2021 16:47:25 +0000
Message-ID: <105026.c841843036@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-841843036
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just confirming that https://github.com/NixOS/nixpkgs/compare/868d348de4bde26b8aa661488a06415feb4f412f..56fcbcd1543188fcc855df7e79fee0a8df259681 is desired changes. Seems like trying to close the loop with hydra.

I'm intending to use x86_64-darwin builders on hydra to produce the bootstrap tools for aarch64-darwin and not introduce any external link the chain of trust. The provisional tools that I built on my local computer were primarily for the [aarch64-darwin jobset](https://hydra.nixos.org/jobset/nixpkgs/aarch64-darwin). This branch adds the cross compiled bootstrap tools job, so once it's merged and they've been built by hydra we can upload them to tarballs.nixos.org and reference them in the stdenv.
