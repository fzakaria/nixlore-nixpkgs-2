From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.8.3 -> 0.9.4
Date: Sat, 18 Sep 2021 11:13:57 +0000
Message-ID: <138313.rc711576247@nixpkgs.nixlore.dev>
In-Reply-To: <138313.patch.f9cd0399cf23@nixpkgs.nixlore.dev>
References: <138313@nixpkgs.nixlore.dev> <138313.patch.f9cd0399cf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138313#discussion_r711576247
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -40,17 +40,17 @@ let
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "15635hcw04nms133k9l5582xbk7frc86nka91yaafl63q6pwbdvg";
> +    sha256 = "021n05csyvza9ifq09qaxypgmlbp3a7xn6r1m4jn8d4rnz38wag6";
>    };
>  
> -  cargoSha256 = "1fxqjhjs4bqq6nzax7xrhwjpv57dk90iw9fl8ilp41wzg7yvyhcm";
> +  cargoSha256 = "12fysxzmqnx7y7yg6fjcv1952s77d46pwi32vnsv62icgqfpw0j4";

you'll probably need something like
```
OPENSSL_NO_VENDOR = 1;
```
to make sure openssl is not building and the dependency that is being passed is actually used.
