From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sat, 17 Feb 2024 12:31:31 +0000
Message-ID: <250927.rc1493329405@nixpkgs.nixlore.dev>
In-Reply-To: <250927.patch.8c10c037f528@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev> <250927.patch.8c10c037f528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#discussion_r1493329405
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix

> We can use torch.cudaPackages to get the same cuda packages as torch. @natsukium 

The current situation is that one can use `buildInputs = [ torch.cxxdev ]` to get the dependencies requried by `torchConfig.cmake`. Hopefully in the future this can be just `.dev` once we switch from `propagatedBuildInputs` to `requiredPythonModules` for the python stuff

> cicc died due to signal 9

Something (gnumake/ninja?) has decided to kill cicc it seems like, so the real error must have happened earlier?
