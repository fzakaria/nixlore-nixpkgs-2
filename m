From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: use github source & enable many more tests
Date: Mon, 13 Feb 2023 22:10:03 +0000
Message-ID: <214990.c1428760411@nixpkgs.nixlore.dev>
In-Reply-To: <214990@nixpkgs.nixlore.dev>
References: <214990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214990#issuecomment-1428760411
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of things that are different between a `nix-shell` and a regular build, mostly that the latter is sandboxed from both the network and wider filesystem. Without the sandbox, a build process is free to reach out and try and find `/usr/bin/foo` which can screw things up.

Have you looked at using `breakpointHook` for package debugging? https://nixos.org/manual/nixpkgs/stable/#breakpointhook
