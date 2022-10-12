From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 18:52:56 +0000
Message-ID: <195359.rc993797188@nixpkgs.nixlore.dev>
In-Reply-To: <195359.rc993092282@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.rc993092282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993797188
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,51 @@
> [...]
> +  # ...
> +
> +  nativeBuildInputs = [
> +    patchActivationBash
> +  ];
> +
> +  postFixup = ''
> +    patchActivationBash $out/bin/activate-foo.zsh ${lib.makeBinPath [ coreutils man which ]}

Thanks a lot for the example context!

The hook is to patch the scripts meant to be sourced by the software users, not the implementation of another setup hook. A setup hook can get all it needs by the `substitutions` attribute and the `@foo@` syntax, while the target scripts are provided by the upstream that might not be easily patched through string-find-and-replacing.
