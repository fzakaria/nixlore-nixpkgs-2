From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 09:18:14 +0000
Message-ID: <133537.rc996815513@nixpkgs.nixlore.dev>
In-Reply-To: <133537.r1143619641@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.r1143619641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996815513
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-ppds/foomatic-ppdfiles.pl b/pkgs/misc/cups/drivers/foomatic-db-ppds/foomatic-ppdfiles.pl
> @@ -0,0 +1,82 @@
> [...]
> +
> +
> +# The package `foomatic-db-engine` contains a
> +# Perl script `foomatic-ppdfile` that can also
> +# be used to extract ppd files from the database.
> +# However, that script only produces one ppd file per call,
> +# but it needs to process the complete database to do so.
> +# To accelerate the process (about two orders of magnitude),

Have you considered contributing this script upstream? With or without this script part of `foomatic-db-engine`, I envision that `foomatic-db-ppds` could be removed, and you'll run that script in `foomatic-db{,-nonfree}` (perhaps conditionally) - making these packages include the ppd files from the databases they came with.
