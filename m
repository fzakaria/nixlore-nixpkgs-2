From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f3: clean-ups and compile on darwin
Date: Mon, 21 Sep 2020 10:03:13 +0000
Message-ID: <98365.rc491925070@nixpkgs.nixlore.dev>
In-Reply-To: <98365.rc491877883@nixpkgs.nixlore.dev>
References: <98365@nixpkgs.nixlore.dev> <98365.rc491877883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98365#discussion_r491925070
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
> @@ -1,38 +1,57 @@
> [...]
> +        --replace '$(dirname $0)' $out/bin
> +     done
> +  '';
> +
> +  buildInputs = [
> +    parted
> +  ]
> +  ++ lib.optional stdenv.isLinux systemd;

good to know :+1:
