From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 02 Nov 2022 15:48:33 +0000
Message-ID: <188086.c1300732172@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1300732172
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-argus FYI I've made some progress on this. I'm now able to build an extension (crx3) without having to check in a secret key; instead, the secret key is automatically generated on each build and I'm extracting the extension id during the build. This is better than before since it no longer requires any secrets and thus could be upstreamed somewhere, e.g. home-manager. However, generating the private key on demand breaks reproducibility since the public key is stored in the artifacts. This is certainly not desirable for nixpkgs, but maybe for home-manager it's acceptable. I don't know.
