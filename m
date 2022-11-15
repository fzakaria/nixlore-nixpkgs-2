From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grilo: add darwin support
Date: Tue, 15 Nov 2022 21:51:22 +0000
Message-ID: <196850.rc1023292881@nixpkgs.nixlore.dev>
In-Reply-To: <196850.rc1023283011@nixpkgs.nixlore.dev>
References: <196850@nixpkgs.nixlore.dev> <196850.rc1023283011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196850#discussion_r1023292881
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
> @@ -50,7 +50,8 @@ stdenv.mkDerivation rec {
>      "-Dintrospection=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
>    ];
>  
> -  doCheck = true;
> +  # Bail out! GLib-GIO-FATAL-CRITICAL: g_inet_address_to_string: assertion 'G_IS_INET_ADDRESS (address)' failed

Yes, it even fails with `__darwinAllowLocalNetworking = true;`.
