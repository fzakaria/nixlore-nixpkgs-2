From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Thu, 12 Jan 2023 21:49:41 +0000
Message-ID: <170466.c1381032288@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1381032288
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this was tested on my end with `nix-build`, and the ofborg check also fails that way. This is one part of why this had to go through the PR lifecycle: it needed to be tested the same way as any other changes.

So this is something I didn't know: there is an implicit `homepage` on `fetchFromGitHub`, huh!

```
nix-repl> (fetchFromGitHub { rev = ""; owner = "samueldr"; repo = "foo"; }).meta.homepage
"https://github.com/samueldr/foo"
```

Anyway, let's [fix it for the *actual* project page, as listed on their project page](https://github.com/NixOS/nixpkgs/compare/9ebad41afb2f63634942e233a7b7c7f99a9d6ff8..3102aa00704eea1d4612932a9826e7fb84cf0b1c).
