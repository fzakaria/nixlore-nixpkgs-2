From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elegy: init at 0.8.4
Date: Sun, 09 Jan 2022 21:24:51 +0000
Message-ID: <154115.rc780833628@nixpkgs.nixlore.dev>
In-Reply-To: <154115.patch.6e1b142c4bf6@nixpkgs.nixlore.dev>
References: <154115@nixpkgs.nixlore.dev> <154115.patch.6e1b142c4bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154115#discussion_r780833628
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pytorch
> +    sh
> +    tensorflow
> +  ];
> +
> +  disabledTests = [
> +    # Fails with `Could not find compiler for platform Host: NOT_FOUND: could not find registered compiler for platform Host -- check target linkage`.
> +    # Runs fine in docker with Ubuntu 22.04. I suspect the issue is the sandboxing in `nixpkgs` but not sure.

potentially related: 
* https://github.com/tensorflow/tensorflow/issues/38205
* "Fix broken dependency (Optional)" section of https://nekodaemon.com/2021/08/04/Easy-way-to-debug-TensorFlow-XLA-Compiler-using-VSCode/

I believe it's coming from this bit here: https://cs.github.com/tensorflow/tensorflow/blob/10ac4ccb57af478fde1f6d479beb0dfa1aa47b8a/tensorflow/compiler/xla/service/compiler.cc?q=Could+not+find+compiler+for+platform+Host#L112-L115
