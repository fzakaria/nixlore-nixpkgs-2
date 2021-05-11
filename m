From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.20.6+k3s1 -> 1.21.0+k3s1
Date: Tue, 11 May 2021 03:25:04 +0000
Message-ID: <122514.c837721753@nixpkgs.nixlore.dev>
In-Reply-To: <122514@nixpkgs.nixlore.dev>
References: <122514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122514#issuecomment-837721753
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the above irc messages, samueldr is spot on! The upstream packaging scripts removed their dependency on git if we just set the right DRONE_* environment variables.

I've verified that we can remove `leaveDotGit` and get back to a deterministic build with that. I tested it with this diff on top of yours: https://github.com/euank/nixpkgs/commit/0631c3a8cca256a9d21563c11dcaf11f97337ec2

If you want to add that on in this PR, that should take care of the hash mismatch you hit.

I also verified the existing test (`nix-build nixos/tests/k3s.nix`) passes with this, so this version bump looks good to me!
