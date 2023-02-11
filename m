From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Sat, 11 Feb 2023 10:07:35 +0000
Message-ID: <214481.rc1103586744@nixpkgs.nixlore.dev>
In-Reply-To: <214481.patch.206da520053c@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev> <214481.patch.206da520053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#discussion_r1103586744
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/squawk/default.nix b/pkgs/development/tools/squawk/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildInputs = [

I think openssl is not needed on Darwin, because they use `Security` instead
```suggestion
  buildInputs = lib.optionals (!stdenv.isDarwin) [
```
