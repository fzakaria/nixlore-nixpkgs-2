From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 20:34:05 +0000
Message-ID: <121546.rc633003149@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc632991981@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc632991981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633003149
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,97 @@
> [...]
> -    sha256 = "06hp6bq5irqvm3h03s79qjgcc3jsjpq150y9aq7anklx9v4nhfqa";
> -  };
> +  configureFlags = [
> +    "--with-system-editline"
> +    "--with-fblog=/var/log/firebird"
> +    "--with-fbconf=/etc/firebird"
> +    "--with-fbsecure-db=/var/db/firebird/system"
> +    "--prefix=$out"

Right. Still those values are likely default anyway. Ideally someone that is actively using Firebird should come by and improve on configuration details. For now building is fixed. I consider fine the way it is. Making less assumptions.
