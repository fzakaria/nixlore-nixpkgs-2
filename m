From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Wed, 08 Jun 2022 16:21:54 +0000
Message-ID: <176901.c1150129674@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1150129674
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few exception, which is why getting rid of `pkgsCross` is tough, but in general enumerating the platforms to be supported vs being parameteric is not good and I get very nervous about platform enumeration happening for no good reason (like flakes).

To be clear *you* wouldn't do that, but I wouldn't want people to read the code and get the wrong impression.

Thinking and reading a bit more, In this case, we are making a regular package set for no other reason than to get `pkgsCross`. But `release-lib.nix` has it's own memoize Nixpkgs and utilities around that. Can we use that instead?
