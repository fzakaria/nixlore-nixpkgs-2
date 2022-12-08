From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: working directory out of memory
Date: Thu, 08 Dec 2022 19:18:26 +0000
Message-ID: <204503.c1343230126@nixpkgs.nixlore.dev>
In-Reply-To: <204503@nixpkgs.nixlore.dev>
References: <204503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204503#issuecomment-1343230126
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in our case using the runtime directory that `systemd` provides makes the most sense for dynamic user, again, with documentation on how to increase the size of the runtime directory.

Currently our module doesn't support static users so `--work` isn't very useful... though I'm guessing our lack of support for static users is an oversight - see details here:
https://github.com/NixOS/nixpkgs/blob/f21f11aa2a02cb78651c6d57546c7d7541f9240c/nixos/modules/services/continuous-integration/github-runner/service.nix#L253-L255
