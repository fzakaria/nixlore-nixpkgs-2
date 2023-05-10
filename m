From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylyzer: init at 0.0.26
Date: Wed, 10 May 2023 17:20:09 +0000
Message-ID: <229114.rc1190203203@nixpkgs.nixlore.dev>
In-Reply-To: <229114.patch.0c4fbd4bf48c@nixpkgs.nixlore.dev>
References: <229114@nixpkgs.nixlore.dev> <229114.patch.0c4fbd4bf48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229114#discussion_r1190203203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/pylyzer/default.nix b/pkgs/development/tools/language-servers/pylyzer/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    git
> +    python3
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [ python3 ];

```suggestion
  buildInputs = [
    python3
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];
```
