From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Tue, 08 Aug 2023 09:36:19 +0000
Message-ID: <247527.rc1286867764@nixpkgs.nixlore.dev>
In-Reply-To: <247527.rc1285767527@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.rc1285767527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1286867764
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -7,41 +7,34 @@
> [...]
>  in
>  
> -fetchurl ((
> -  if (pname != "" && version != "") then
> -    {
> -      name = "${pname}-${version}";
> -      inherit pname version;
> -    }

No, `fetchurl` derivation has code that overrides all that logic anyway. It never did anything.
