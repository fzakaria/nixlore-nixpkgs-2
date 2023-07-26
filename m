From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: more info for darwin.linux-builder
Date: Wed, 26 Jul 2023 15:45:58 +0000
Message-ID: <245004.rc1275170063@nixpkgs.nixlore.dev>
In-Reply-To: <245004.rc1275147957@nixpkgs.nixlore.dev>
References: <245004@nixpkgs.nixlore.dev> <245004.rc1275147957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245004#discussion_r1275170063
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -45,10 +46,39 @@ nixos login: builder (automatic login)
> [...]
> +$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
> +```
> +
> +Your host user should belong to the group `nixbld`:
> +
> +```ShellSession
> +$ sudo dseditgroup -o edit -a $(whoami) -t user nixbld
> +```

I think I've added the current user to `nixbld` to be able to use `nix store ping`, which I see it's unnecessary, because  `nix store ping` can only be run as `sudo`
