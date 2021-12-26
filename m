From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.tensorflowWithCuda fails to build: can't load dynamic library libcudart.so.11.0
Date: Sun, 26 Dec 2021 10:10:10 +0000
Message-ID: <152064.c1001145089@nixpkgs.nixlore.dev>
In-Reply-To: <152064@nixpkgs.nixlore.dev>
References: <152064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152064#issuecomment-1001145089
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the message `Could not load dynamic library 'libcudart.so.11.0'` is a red herring: it's expected that CUDA runtime is not available inside the sandboxed build environment and the successful TF builds display this message as well.

Also note that for me on c9044f1d (recent nixpkgs `master` branch) the vanilla `tensorflowWithCuda` builds fine, so might be an issue with either commit / branch you're at or your local environment (e.g. the build without full sandboxing / isolation, OOM, etc)?
