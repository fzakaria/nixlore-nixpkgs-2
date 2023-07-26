From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: more info for darwin.linux-builder
Date: Wed, 26 Jul 2023 15:34:02 +0000
Message-ID: <245004.rc1275153676@nixpkgs.nixlore.dev>
In-Reply-To: <245004.patch.fed57ba418ce@nixpkgs.nixlore.dev>
References: <245004@nixpkgs.nixlore.dev> <245004.patch.fed57ba418ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245004#discussion_r1275153676
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -45,10 +46,39 @@ nixos login: builder (automatic login)
> [...]
> +$ sudo dseditgroup -o edit -a $(whoami) -t user nixbld
> +```
> +
> +To test that the builder is working run (you'll have to run it as sudo):
> +
> +```ShellSession
> +$ sudo nix store ping --store ssh-ng://builder@linux-builder
> +```

This command doesn't work for me, it asks me to enter a password rather than using the key file.

To make this command work on my machine, I had to edit `/etc/ssh/ssh_config.d/100-linux-builder.conf` to include:

```
Host linux-builder
  ...
  IdentityFile /etc/nix/builder_ed25519
```
