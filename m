From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Sun, 30 Jul 2023 20:21:00 +0000
Message-ID: <246209.rc1278614879@nixpkgs.nixlore.dev>
In-Reply-To: <246209.patch.83f9448e6439@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.patch.83f9448e6439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1278614879
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [cmake];
> +
> +  buildInputs = [boost];
> +
> +  postInstall = ''
> +    sed -i s/\$\{PACKAGE_PREFIX_DIR}// $out/share/NumCpp/cmake/NumCppConfig.cmake

For simple substitutions we tend to prefer `substituteInPlace` but it's not a major issue.
