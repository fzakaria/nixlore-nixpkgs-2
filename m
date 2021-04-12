From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Mon, 12 Apr 2021 20:08:58 +0000
Message-ID: <119164.rc611920684@nixpkgs.nixlore.dev>
In-Reply-To: <119164.rc611229185@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev> <119164.rc611229185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#discussion_r611920684
X-GitHub-Login: stephank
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

See for example: https://github.com/NixOS/nixpkgs/blob/0c896e754d968655826d4eeb319dde68cfb33b39/pkgs/top-level/all-packages.nix#L746-L748

(You inject in `pkgs/top-level/all-packages.nix`, so you can use it as an input.)
