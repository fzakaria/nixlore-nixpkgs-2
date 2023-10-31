From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 31 Oct 2023 15:51:05 +0000
Message-ID: <188301.c1787496757@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1787496757
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ursi I see, we obviously can't justify this as a use case for that feature, but if you have a practical use case let me know in https://github.com/NixOS/nixpkgs/issues/264541. I'd be also very happy to get feedback on the library in general, probably best to open issues and ping me if you encounter problems :)

Regarding performance, I've done a benchmark before, and indeed it's less performant, however it's not possible to improve it without updating the builtins, see https://github.com/NixOS/nix/issues/8820. In fact it's the same problem you've had to work around in this very PR here (doing a recursive `readDir`). If performance of this is important to you, leave a :+1: or a comment there.

In any case, I've done my best to optimise the file set library as much as possible without any such builtin, there's even [a benchmark](https://github.com/NixOS/nixpkgs/tree/master/lib/fileset#benchmark) to check for regressions.
