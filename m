From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Mon, 23 May 2022 18:50:26 +0000
Message-ID: <174093.rc879776076@nixpkgs.nixlore.dev>
In-Reply-To: <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev> <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#discussion_r879776076
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,31 @@ buildImage {
> [...]
> +users and groups.
> +
> +It also provides a `/etc/nsswitch.conf`, configuring NSS host resolution to
> +first check `/etc/hosts`, before checking DNS, as the default in the absence of
> +a config file (`dns [!UNAVAIL=return] files`) is quite unexpected.
> +
> +You usually might to pair it with binSh, which provides `bin/sh` as a symlink
> +to `bashInteractive` (as `/bin/sh` is configured as a shell).

I'd expect this to be in a new section for discoverability and focus.

The sentence is a bit broken. You probably meant:

might want to pair

... but I think that's unnecessarily fluffy. How about

```suggestion
You can pair it with `binSh`, which provides `bin/sh` as a symlink
to `bashInteractive` (as `/bin/sh` is configured as a shell).
```
