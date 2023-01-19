From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Thu, 19 Jan 2023 00:27:50 +0000
Message-ID: <211459.c1396280468@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396280468
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assumes that ssh is actually setup on localhost, and that current user can ssh to localhost without jumping through any hoops (e.g. confirming that they really want to use the key from the agent).

Also, I expect that doing so will create amusingly confusing invocations of `nix-copy-closure` which will end up copying from a host to the very same host and will never do anything, confusing anyone who will be trying to debug any problem in that area (because they would initially assume that those invocations are not totally useless).
