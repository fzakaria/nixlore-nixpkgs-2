From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jsonnet on darwin-aarch64
Date: Mon, 26 Jun 2023 18:49:48 +0000
Message-ID: <239912.c1608051916@nixpkgs.nixlore.dev>
In-Reply-To: <239912@nixpkgs.nixlore.dev>
References: <239912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239912#issuecomment-1608051916
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't have a Mac around to test with, but from glancing at the build log it appears the problem may go away if you remove `"-DBUILD_STATIC_LIBS=ON"` from `cmakeFlags` in the jsonnet derivation, or make it conditional on stdenv.hostPlatform.isStatic as @SuperSandro2000 suggested in #236510.
