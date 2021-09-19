From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Sun, 19 Sep 2021 12:09:46 +0000
Message-ID: <137601.rc711734689@nixpkgs.nixlore.dev>
In-Reply-To: <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r711734689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/etc-files.section.md b/doc/builders/packages/etc-files.section.md
> @@ -0,0 +1,18 @@
> [...]
> +Certain calls in glibc require access to runtime files found in /etc such as `/etc/protocols` or `/etc/services`
> +
> +> [getprotobyname](https://linux.die.net/man/3/getprotobyname) is one such function
> +
> +On non-NixOS distributions these files are typically provided by packages (i.e. _netbase_) if not already pre-installed in your distribution.
> +This can cause some non-reproducibility for some code if they rely on these files being present.
> +
> +The simplest way to add these files to your dependency closure is by exporting the `NIX_ETC_PROTOCOLS` or `NIX_ETC_SERVICES` environment variable pointing it to the [iana-etc](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.iana-etc.x86_64-linux) package.

```suggestion
The simplest way to add [iana-etc](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.iana-etc.x86_64-linux) to your buildInputs:

<example-here>

This will set `NIX_ETC_PROTOCOLS` and `NIX_ETC_SERVICES` environment variables to files in the `iana-etc` package
```
