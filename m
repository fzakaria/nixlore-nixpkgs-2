From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Fri, 07 Jul 2023 10:25:05 +0000
Message-ID: <223144.c1625199662@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-1625199662
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> its a shame that i cant use writeShellApplication and get the shellcheck functionality and other stuff for free

How about adding `runHook postBuild`  (or should we name it `postInstall`?) to `writeTextFile` before `checkPhase`? We could pass that as an input argument (default to `null`) to `writeShellApplication`, and use it to modify the file in-place inside our new builder.
