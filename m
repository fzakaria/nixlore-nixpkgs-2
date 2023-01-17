From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.enchant: use enchant2
Date: Tue, 17 Jan 2023 11:35:32 +0000
Message-ID: <211192.rc1072098281@nixpkgs.nixlore.dev>
In-Reply-To: <211192.patch.6efdd8b4835b@nixpkgs.nixlore.dev>
References: <211192@nixpkgs.nixlore.dev> <211192.patch.6efdd8b4835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211192#discussion_r1072098281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -311,10 +311,8 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>            name = "enchant";
> -          buildInputs = [ enchant1 ];
> -          configureFlags = [ "--with-enchant=${enchant1}" ];
> -          # enchant1 doesn't build on darwin.
> -          enable = (!stdenv.isDarwin);
> +          buildInputs = [ enchant2 ];
> +          configureFlags = [ "--with-enchant" ];
>            doCheck = false;

While at it, we can enable tests

```suggestion
          preCheck = ''
            export XDG_DATA_DIRS="${hunspellDicts.en-us}/share"
          '';
```
