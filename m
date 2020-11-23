From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Mon, 23 Nov 2020 14:55:38 +0000
Message-ID: <104494.c732212896@nixpkgs.nixlore.dev>
In-Reply-To: <104494@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#issuecomment-732212896
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question mark version is a consequence of the build not using `goreleaser` which substitutes these values before building a release binary. This issue is also present if you were to use `go get` to install `chroma`.

To avoid meddling around with goreleaser which is made for an different purpose than just building a package in a sandbox environment I have now opted to substitute the necessary variables in `patchPhase` like [goreleaser would do](https://goreleaser.com/environment/#using-the-mainversion).

If you test again you'll see that `chroma --version` works as expected.
