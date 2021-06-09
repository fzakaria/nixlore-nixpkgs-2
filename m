From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeShellScript rejects valid scripts that use extglob
Date: Wed, 09 Jun 2021 18:28:29 +0000
Message-ID: <126344.c857952542@nixpkgs.nixlore.dev>
In-Reply-To: <126344@nixpkgs.nixlore.dev>
References: <126344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126344#issuecomment-857952542
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not suggesting we change the interface.

Possible solutions I see:

- use `${stdenv.shell} -O extglob -n`. This makes the assumption that `stdenv.shell` is bash (by the way, why isn't this `runtimeShell`?), and might accept invalid scripts (but this is already the case anyway; `-n` is only a very primitive form of validation).
- remove the `checkPhase` altogether (I'm guessing people don't want this).
- make `writeTextFile` overridable.
