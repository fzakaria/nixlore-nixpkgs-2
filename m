From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix breakage introduced by upgrade to 1.22
Date: Fri, 13 Aug 2021 17:10:53 +0000
Message-ID: <133793.c898604056@nixpkgs.nixlore.dev>
In-Reply-To: <133793@nixpkgs.nixlore.dev>
References: <133793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133793#issuecomment-898604056
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder, we don't have #132087 merged yet, so the tests still sometimes fail when kube-apiserver runs out of restarts waiting for certificates to appear.  We just have to re-run the tests a few times until they succeed.  Also, the way to run all the tests now is `nix-build --no-out-link -A kubernetes.passthru.tests`.  Any other method probably requires that you list the 4 tests one by one.
