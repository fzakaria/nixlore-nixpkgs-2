From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: add separate .dev output
Date: Fri, 08 Apr 2022 10:59:36 +0000
Message-ID: <167728.c1092741074@nixpkgs.nixlore.dev>
In-Reply-To: <167728@nixpkgs.nixlore.dev>
References: <167728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167728#issuecomment-1092741074
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There might be others that we then get fixed "for free" and all Qt applications _should_ be propagating some builds and therefore not have an empty $dev.

I didn't do that in the first place because any package that doesn't provide a library doesn't need a separate output. In fact, there is logic that suppresses the creation of `nix-support/propagated-build-inputs` if there is only one output. The drawback is creating another output for only the `propagated-build-inputs` that will never be used in many cases. I'm willing to pursue this, but it will probably take me about one month to rebuild and test Qt.
