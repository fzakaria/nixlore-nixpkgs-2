From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub runner failing
Date: Thu, 10 Feb 2022 14:21:29 +0000
Message-ID: <158970.c1034978174@nixpkgs.nixlore.dev>
In-Reply-To: <158970@nixpkgs.nixlore.dev>
References: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1034978174
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting!

I think, however, this isn't strictly a bug. The upstream runner assumes that its root directory is writable to store configuration data. When using Nix, the runner artifacts live in the Nix store which is read-only. Therefore, we patched the runner to have it consider the value of the environment variable `RUNNER_ROOT` as its root directory.

Also refer to the NixOS module:

https://github.com/NixOS/nixpkgs/blob/5bc03b163ad1fbd5339481e2d9827e9f8a658e60/nixos/modules/services/continuous-integration/github-runner.nix#L209-L218
