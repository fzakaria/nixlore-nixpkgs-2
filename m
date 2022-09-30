From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Fri, 30 Sep 2022 20:46:56 +0000
Message-ID: <193296.c1264010212@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1264010212
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @arcnmx for the input. I think I'm slowly starting to better understand the situation.

- `checkMeta` defaulted to false, which I considered a long-standing issue and thus changed it.
- `checkMetaRecursively` defaults to false, and we probably want to have that changed too
- Due to the default values, both have almost never been tested together, and thus never worked. When enabling both, it produces some infinitive recursion error on some packages. I tried debugging it but then ran [into segfaults](https://github.com/NixOS/nix/issues/6772) 😒
- My tolerance of undocumented options is limited. If we want to keep it in, it must be properly documented.
