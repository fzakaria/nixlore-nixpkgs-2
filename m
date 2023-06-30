From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Fri, 30 Jun 2023 15:18:06 +0000
Message-ID: <239969.rc1247987304@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1247987304
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

Can't say if it makes much sense, but what about introducing `pypa/build` after all? Then we can invoke meson the upstream way without waiting for pip, and we won't be triggering too many rebuilds in this PR
