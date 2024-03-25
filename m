From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 14:53:45 +0000
Message-ID: <254916.rc1537727504@nixpkgs.nixlore.dev>
In-Reply-To: <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1537727504
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=maa-assistant-arknights
> +  postPatch = ''
> +    sed -e 's/RUNTIME\sDESTINATION\s\./ /g' \
> +        -e 's/LIBRARY\sDESTINATION\s\./ /g' \
> +        -e 's/PUBLIC_HEADER\sDESTINATION\s\./ /g' -i CMakeLists.txt
> +    sed -e 's/find_package(asio /# find_package(asio /g' \
> +        -e 's/asio::asio/ /g' -i CMakeLists.txt

I'd prefer `substituteInPlace` with `--replace-fail` for regex-free substitutions.
