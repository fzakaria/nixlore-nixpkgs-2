From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Thu, 07 Jul 2022 20:14:31 +0000
Message-ID: <179472.rc916246044@nixpkgs.nixlore.dev>
In-Reply-To: <179472.patch.3b9048a3cefb@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.patch.3b9048a3cefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r916246044
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
>      python3.pkgs.wrapPython
>    ];
>  
> -  outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";

This will require corresponding changes to `postInstall`.
