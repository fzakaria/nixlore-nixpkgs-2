From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: init at 2.22
Date: Sat, 08 Aug 2020 08:27:08 +0000
Message-ID: <93888.rc467390677@nixpkgs.nixlore.dev>
In-Reply-To: <93888.rc460501661@nixpkgs.nixlore.dev>
References: <93888@nixpkgs.nixlore.dev> <93888.rc460501661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93888#discussion_r467390677
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildPhase = ''
> +    # Default target builds tests as well, and the tests want a static
> +    # libc.
> +    make libs tools $makeFlags
> +  '';
> +
> +  installPhase = ''
> +    make install install-docs $makeFlags

> When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.

Why? As I understand it, the hooks are stdenv hooks, not derivation hooks, and are for the derivation to use if it wants to. It’s not like the hooks are a generic, consistent way to allow users of packages to insert extra commands, because if I had used `preInstall` here, somebody overriding that would break the package.

> Though, in this case, why not rely on the default `installPhase` and specify `installTargets = [ "install" "install-docs" ];`?

Because I didn’t know about those! Thanks!
