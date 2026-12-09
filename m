From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:22:38 +0000
Message-ID: <584100.rc4862292111@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.25a412f422e1@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.25a412f422e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4862292111
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209192238.a4OFQCkdFAgQQkTV-kcqQNQZw8cudJ3qipliJpe11YY@z>

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -71,10 +69,14 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
>  
> -  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTests = [
> +    # https://github.com/devpi/devpi/issues/1136
> +    "test_markdown_description_with_content_type"
> +  ]
> +  ++ (lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
