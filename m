From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Mon, 12 Apr 2021 19:53:59 +0000
Message-ID: <119164.rc611912028@nixpkgs.nixlore.dev>
In-Reply-To: <119164.rc611229185@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev> <119164.rc611229185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#discussion_r611912028
X-GitHub-Login: SamirTalwar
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

@SuperSandro2000: I can't make `Security` an input here, at least not just by updating the parameters at the top. Any idea how I can make it injectable directly?
