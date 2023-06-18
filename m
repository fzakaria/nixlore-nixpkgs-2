From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.6.0
Date: Sun, 18 Jun 2023 17:56:50 +0000
Message-ID: <237912.rc1233352122@nixpkgs.nixlore.dev>
In-Reply-To: <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
References: <237912@nixpkgs.nixlore.dev> <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237912#discussion_r1233352122
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,19 +1,20 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  buildInputs = [ linux-pam ];
> -  makeFlags = [ "FLAGS=-Wno-error" ];
> +  hardeningDisable = [ "all" ];
> +  nativeBuildInputs = [ git ];
> +  buildInputs = [ libxcb linux-pam ];

Shouldn't `libxcb` be in `nativeBuildInputs` ?
