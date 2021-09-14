From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fclones: add Darwin support, bump 0.14.0 -> 0.15.0
Date: Tue, 14 Sep 2021 12:03:48 +0000
Message-ID: <137626.rc708197958@nixpkgs.nixlore.dev>
In-Reply-To: <137626.patch.eeae23051f4f@nixpkgs.nixlore.dev>
References: <137626@nixpkgs.nixlore.dev> <137626.patch.eeae23051f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137626#discussion_r708197958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -1,20 +1,27 @@
> [...]
>    };
>  
> -  cargoSha256 = "1gcb46k7bwdfsf6hyvmi6dna1nf6myzy63bhjfp0wy7c8g4m2mg8";
> +  cargoSha256 = "sha256-5qX45FJFaiE1vTXjllM9U1w57MX18GgKEFOEBMc64Jk=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ udev ];
> +  buildInputs = [ ] ++ lib.optionals (stdenv.isDarwin) [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
