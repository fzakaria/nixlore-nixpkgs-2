From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 12 Apr 2023 05:06:00 +0000
Message-ID: <225401.rc1163609621@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163369287@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163369287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163609621
X-GitHub-Login: drupol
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

> Composer does not guarantee stability of what it outputs in `vendor/`,

Apparently it does on some conditions:

[![php composer reproducibility matrix](https://planttext.com/api/plantuml/png/lPB1JWCn34Jl-Of8t29HVg2gAlN2gQguTdj8DeQQJUp8cmNwztYtbAeIz820OqRpF1FBoxvwgHafPb-CwJiaAzo3CSvkxZSDhJWNVKj30aKu3Yq6J5WF3RrYtTjvMBGV5ekaqrAQtuL5GwfcJr47EVi0Qi3AefG24tYYPedRRaJKwCxgSyzqDlkXSc8VGMwBm2E-dG3tNG4ROEzVm19BLkamcTtsvaa0Q3SscZxZGu8hmJpKNymMY3kxvchbClsh_Op9_xIYX1rSU8OIVOLF_ahplzdRZmkP9UWX7u_v7G00)](https://planttext.com/?text=lPB1JWCn34Jl-Of8t29HVg2gAlN2gQguTdj8DeQQJUp8cmNwztYtbAeIz820OqRpF1FBoxvwgHafPb-CwJiaAzo3CSvkxZSDhJWNVKj30aKu3Yq6J5WF3RrYtTjvMBGV5ekaqrAQtuL5GwfcJr47EVi0Qi3AefG24tYYPedRRaJKwCxgSyzqDlkXSc8VGMwBm2E-dG3tNG4ROEzVm19BLkamcTtsvaa0Q3SscZxZGu8hmJpKNymMY3kxvchbClsh_Op9_xIYX1rSU8OIVOLF_ahplzdRZmkP9UWX7u_v7G00)

This is the reason why I set the `autoloader-prefix` in the `builder`.
