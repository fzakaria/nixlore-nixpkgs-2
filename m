From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: more info for darwin.linux-builder
Date: Wed, 26 Jul 2023 15:54:49 +0000
Message-ID: <245004.rc1275180894@nixpkgs.nixlore.dev>
In-Reply-To: <245004.rc1275143764@nixpkgs.nixlore.dev>
References: <245004@nixpkgs.nixlore.dev> <245004.rc1275143764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245004#discussion_r1275180894
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -57,19 +87,22 @@ builders = ssh-ng://builder@linux-builder ${ARCH}-linux /etc/nix/builder_ed25519
> [...]
> -… and then restart your Nix daemon to apply the change:
> +… we attach the `--json` flag in order to retrieve the output.
> +Which can be used to copy the result from the builder to your host's nix store.
>  
>  ```ShellSession
> -$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
> +nix copy --from ssh-ng://builder@linux-builder OUTPUT
>  ```

I've been using `docker.streamLayeredImage` and the result is a script to some nix store paths 🤔 maybe I should try something simpler
