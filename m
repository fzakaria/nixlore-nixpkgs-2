From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 07:30:21 +0000
Message-ID: <195359.rc993092282@nixpkgs.nixlore.dev>
In-Reply-To: <195359.r1138554320@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.r1138554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993092282
X-GitHub-Login: fricklerhandwerk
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

This needs an example of `activate-foo` to make clear why we call it that way. Something like

> Given a build hook `foo` that depends on `sed`, `man` and `which` (it seems we may need a more sensible example), patch the hook to have its dependencies available without interfering with the rest of the `setup` environment.
