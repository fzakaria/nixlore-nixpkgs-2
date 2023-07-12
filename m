From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix darwin build
Date: Wed, 12 Jul 2023 09:50:48 +0000
Message-ID: <242966.rc1260922005@nixpkgs.nixlore.dev>
In-Reply-To: <242966.patch.2a710a92dc53@nixpkgs.nixlore.dev>
References: <242966@nixpkgs.nixlore.dev> <242966.patch.2a710a92dc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242966#discussion_r1260922005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -22,6 +25,12 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [
>      python3
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ];
> +
> +  buildInputs = [ ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
