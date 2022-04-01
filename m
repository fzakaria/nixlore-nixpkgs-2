From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Fri, 01 Apr 2022 02:36:48 +0000
Message-ID: <161570.c1085349185@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1085349185
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the time I did not want to separate into a `checkNativeBuildInputs` (just enabling `strictDeps` was already quite the effort). By now, I think we should go that way. It's quite some work, updating all Python expressions, but it is fairly simple. Who knows, maybe someone knows how to automate it. It's primarily moving `pytestCheckHook` from `checkInputs` to `checkNativeInputs`, though there are some other packages as well.

@siraben has recently made a program that uses treesitter to find these
https://github.com/siraben/nix-lint
