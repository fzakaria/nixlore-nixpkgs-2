From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: init at 0.2.0
Date: Sat, 29 Aug 2020 06:35:45 +0000
Message-ID: <96537.rc479615723@nixpkgs.nixlore.dev>
In-Reply-To: <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
References: <96537@nixpkgs.nixlore.dev> <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96537#discussion_r479615723
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dot-http/default.nix b/pkgs/development/tools/dot-http/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1s2q4kdldhb5gd14g2h6vzrbjgbbbs9zp2dgmna0rhk1h4qv0mml";
> +  };
> +
> +  cargoSha256 = "0an3hskq1k2j4gdn8wvhfb9pqsc34ibs5bv7sjznkp5jma6fdr9w";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [

```suggestion

  buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [
```
