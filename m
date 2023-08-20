From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Sun, 20 Aug 2023 22:33:39 +0000
Message-ID: <250352.rc1299445040@nixpkgs.nixlore.dev>
In-Reply-To: <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1299445040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,20 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
>  
>  ## Quick Start to Adding a Package
>  
> -To add a package to Nixpkgs:
> +Each new package has a cost for the maintainers, Hydra and users downloading
> +Nixpkgs. Before adding a new package, please consider the following questions:
> +* Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.

Remark: I will go further, I had discussions with @Foxboron on this who had some of his projects "too early packaged" and he was not really comfortable with this.

For example, we can also be explicit and say "if the author explicitly asks for not being packaged", etc. I mean, it's obvious in retrospective in packaging `unstable-XYZ`-type of packages.

I would just like to distinguish:

- software that is used and can be used because it has been there for a while, but no release or security fixes in latest HEAD, etc.
- software that is being actively developed and can be already ~usable as a sneak peek, but with absolute no quality guarantees.

The former is fine without "first release", the latter is very much meh IMHO.
