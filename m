From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Wed, 16 Nov 2022 14:42:51 +0000
Message-ID: <201189.c1317130707@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1317130707
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help. The observation in my previous comments was wrong. The content of the cert file in the nix store was actually not correct. I was testing with `NIX_GIT_SSL_CAINFO` and `NIX_SSL_CERT_FILE` variables set in the `/etc/bash.bashrc`, which made the difference. So, it did not work, but for another reason. Sorry about the confusion.

Anyway, your last suggestion works, with minor filename change, to match the actual cert filename `/etc/ssl/certs/ca-certificates.crt`, instead of `ca-bundle.crt`. But it only works if the environment variable `NIX_GIT_SSL_CAINFO` is not set. It looks like this variable has priority, but the path is not visible during nix-build.

Question: When `nix-build` reports something like
```
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': SSL certificate problem: unable to get local issuer certificate
```
... where does it look for the certificate files?

Another confusion is that the source code actually contains `impureEnvVars`. This makes me belive that one should actually be able to override it. It just doesn't work correctly.

https://github.com/NixOS/nixpkgs/blob/a110f08f12eb10a25e1e0c7545c13e1246d0da25/pkgs/build-support/fetchgit/default.nix#L91-L95
