From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Sun, 11 Apr 2021 20:40:42 +0000
Message-ID: <119164.rc611243350@nixpkgs.nixlore.dev>
In-Reply-To: <119164.rc611229185@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev> <119164.rc611229185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#discussion_r611243350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -3,27 +3,28 @@
> [...]
>    });
>  
>    cargoPatches = [ ./cargo-lock.patch ];
> -  cargoSha256 = "1dv8vcjy8r9z19grj4gms05bhaafyr42y3q69h3azwq6dmacfd3y";
> +  cargoSha256 = "1fxm4jgg95igqadi97dzhrw7bhi5hfh7ww81c3z4yk0lznbzv6mx";
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +  buildInputs = [ libiconv ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
```
darwin shouldn't be an input as it cannot be easily overwriten.
