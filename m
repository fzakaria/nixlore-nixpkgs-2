From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 12:53:12 +0000
Message-ID: <207534.rc1058328938@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058328938
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    libxmlxx
> +    libyamlcpp
> +    lttng-ust
> +    mesa
> +    nettle
> +    pcre
> +    pcre2
> +    python3Packages.pillow

Are you sure these dependencies are correct - two different versions of `pcre`, and a Python package on its own (instead of a Python interpreter wrapped with the package: `python3.withPackages (ps: with ps; [ pillow ])`)? Maybe the inputs could use another check.

Edit: Python3 wrapped with PIL needs to go to `nativeBuildInputs`, it's used to run a Python script at build time: https://github.com/MirServer/mir/blob/a86a1e9f28a1a83140143d96b6ae30ad4e5d5e9f/examples/miral-shell/spinner/CMakeLists.txt#L25-L43
