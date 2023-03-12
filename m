From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sun, 12 Mar 2023 07:28:48 +0000
Message-ID: <220442.c1465111732@nixpkgs.nixlore.dev>
In-Reply-To: <220442@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#issuecomment-1465111732
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could this be related to why attiny is broken?
> 
> https://github.com/NixOS/nixpkgs/blob/0c4800d579af4ed98ecc47d464a5e7b0870c4b1f/pkgs/build-support/bintools-wrapper/default.nix#L299

yes and no. just adding the tiny libdirs does not seem to be enough for some reason, the devices libs are found but crt objects still aren't. replacing that whole section with the `-B` argument should also solve the problem.
