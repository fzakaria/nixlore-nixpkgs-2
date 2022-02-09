From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Wed, 09 Feb 2022 14:05:17 +0000
Message-ID: <157329.rc802695279@nixpkgs.nixlore.dev>
In-Reply-To: <157329.rc800858255@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.rc800858255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r802695279
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +
> +There are some snippets NixOS enables by default because disabling them would
> +most likely break you system. This section lists a few of them and what they
> +do:
> +
> +- `binsh` creates `/bin/sh` which points to the runtime shell
> +- `etc` sets up the contents of `/etc`, this includes systemd units and
> +  excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` (which are managed by

I think it's necessary to mention these because these are files where I think it's overly likely they get inspected by a interested user.

`/etc/hostname` is managed by the `etc` snippet.

**Edit**: I made it clear that the snippet only sets the kernel's hostname
