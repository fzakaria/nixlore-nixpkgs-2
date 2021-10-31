From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:47:27 +0000
Message-ID: <144037.rc739893974@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887249@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739893974
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    mkdir build
> +    (cd build && cmake "$src")
> +    cmake --build build
> +
> +    ( # Making a wrapper that binds assets with the executable
> +      printf '#! %s\n' ${esc runtimeShell}
> +      printf 'cd -- %s\n' ${esc (esc assets)}
> +      printf 'exec -a "$0" %s/bin/%s "$@"\n' "'$out'" ${esc (esc unwrappedName)}

I replaced this piece of code with `wrapProgram`.
