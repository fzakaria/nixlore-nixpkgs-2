From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppreference-doc: init at 2022.07.30
Date: Sun, 04 Sep 2022 09:56:46 +0000
Message-ID: <188549.rc962285078@nixpkgs.nixlore.dev>
In-Reply-To: <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
References: <188549@nixpkgs.nixlore.dev> <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188549#discussion_r962285078
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/cppreference-doc/default.nix b/pkgs/development/misc/cppreference-doc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru = { inherit pname version; };
> +
> +  meta = with lib; {
> +    description = "C++ standard library reference";
> +    homepage = "https://en.cppreference.com";
> +    license = licenses.cc-by-sa-30;
> +    maintainers = with maintainers; [ panicgh ];
> +    platforms = platforms.all;

I've seen in other cases where `postFetch` was used, that `meta.hydraPlatforms = [];` was set.

This makes me wonder if Hydra should build this pkg, which is only downloading and unpacking?

```suggestion
    platforms = platforms.all;
    hydraPlatforms = [];
```
