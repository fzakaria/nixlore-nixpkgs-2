From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 22:36:33 +0000
Message-ID: <225401.rc1163396854@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163369287@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163369287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163396854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      mkdir -p $out
> +      cp -ar ${vendorDir} $out/
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHashMode = "recursive";

Hmm, I guess we would have to remove the autoloader part. But I guess at that point it would be simpler to go the repo route like [composition-c4 does](https://github.com/fossar/composition-c4/blob/493ddc4a8279cde3bee0db1d04fd7d4838d51ab9/src/composer-setup-hook.sh#L20).
