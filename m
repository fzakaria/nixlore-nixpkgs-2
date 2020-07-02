From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix: init at 3.1.5, add support to slurm, openmpi
Date: Thu, 02 Jul 2020 17:54:56 +0000
Message-ID: <92048.rc449181378@nixpkgs.nixlore.dev>
In-Reply-To: <92048.rc449159831@nixpkgs.nixlore.dev>
References: <92048@nixpkgs.nixlore.dev> <92048.rc449159831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92048#discussion_r449181378
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  configureFlags = [
> +    "--with-libevent=${libevent.dev}"
> +    "--with-munge=${munge}"
> +    "--with-hwloc=${hwloc.dev}"
> +  ];
> +
> +  preConfigure = ''
> +    ./autogen.pl

No, unfortunately not (I tried but it can't find some m4 files).
