From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faiss: init at 1.7.2
Date: Mon, 11 Apr 2022 00:41:07 +0000
Message-ID: <168197.rc846876427@nixpkgs.nixlore.dev>
In-Reply-To: <168197.rc846874880@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev> <168197.rc846874880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197#discussion_r846876427
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/pytest-suite.nix b/pkgs/development/libraries/science/math/faiss/pytest-suite.nix
> @@ -0,0 +1,30 @@
> +{ lib

I could write a custom `checkPhase ` instead, but since the linkage takes rather long for this package, I tried to untangle the derivation and the tests. I grepped for modules that potentially could do something similar first and there were e.g. matches for running `pytest` in `passthru.tests`.

On a side note, I think separating long tests from long builds is desirable for big packages, including some that are already in nixpkgs. I cannot defend the particular structure though
