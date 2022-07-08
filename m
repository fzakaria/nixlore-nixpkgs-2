From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 06:45:14 +0000
Message-ID: <180299.rc916510696@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916510696
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    longDescription = ''
> +      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ DAlperin jk ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

If you separate the dists attribute set (object)

E.g.

dists = { x86-64_linux: { ... }, ... }
dist = dists.${xyz}

You can then build the platforms list like so:

`platforms = builtins.attrNames dists;`

https://nixos.org/manual/nix/stable/expressions/builtins.html#builtins-attrNames

And it'll always be up to date
