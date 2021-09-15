From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Wed, 15 Sep 2021 16:09:25 +0000
Message-ID: <137601.rc709338277@nixpkgs.nixlore.dev>
In-Reply-To: <137601.rc708848436@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.rc708848436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r709338277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/nix-nss-open-files.patch b/pkgs/development/libraries/glibc/nix-nss-open-files.patch
> @@ -0,0 +1,36 @@
> [...]
> +   if (*stream == NULL)
> +     {
> +-      *stream = __nss_files_fopen (DATAFILE);
> +-
> ++      const char *file = DATAFILE;
> ++
> ++      // use the Nix environment vaiable such as `NIX_etc_protocols`
> ++      char *path = getenv (NIX_DATAFILE);

A nice example.  I wonder if overriding locale archive could also be a risk.  Perhaps we'd better switch it to `secure_getenv`, too.
