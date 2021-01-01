From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fix string escaping
Date: Fri, 01 Jan 2021 09:26:48 +0000
Message-ID: <108086.rc550750317@nixpkgs.nixlore.dev>
In-Reply-To: <108086.patch.53d60cf424e9@nixpkgs.nixlore.dev>
References: <108086@nixpkgs.nixlore.dev> <108086.patch.53d60cf424e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108086#discussion_r550750317
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcutl/default.nix b/pkgs/development/libraries/libcutl/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>    };
>  
> -  majmin = builtins.head ( builtins.match "([[:digit:]]\.[[:digit:]]+)\.*" "${version}" );
> +  majmin = builtins.head ( builtins.match "([[:digit:]]\\.[[:digit:]]+)\\.*" "${version}" );

```suggestion
  majmin = builtins.head ( builtins.match "([[:digit:]]\\.[[:digit:]]+).*" "${version}" );
```

That should fix the evaluation. It does go to show that these constructs are dodgy. "\\.*" would be too strict to match the rest of the sequence, in this instance ".0"
