From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 15:07:52 +0000
Message-ID: <241689.rc1253254769@nixpkgs.nixlore.dev>
In-Reply-To: <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253254769
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  inherit version;
> +
> +  pname = "scrypt";
> +
> +  src = fetchFromGitHub {
> +    owner = "DomBlack";
> +    repo = "php-scrypt";
> +    rev = version;

```suggestion
  version = "2.0.1";
in buildPecl {
  inherit version;

  pname = "scrypt";

  src = fetchFromGitHub {
    owner = "DomBlack";
    repo = "php-scrypt";
    rev = "v${version}";
```

The version strring shouldn't contain the letter `v` :slightly_smiling_face:
