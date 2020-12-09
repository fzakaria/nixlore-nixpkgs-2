From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Wed, 09 Dec 2020 14:37:22 +0000
Message-ID: <106380.rc539358712@nixpkgs.nixlore.dev>
In-Reply-To: <106380.rc538934929@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev> <106380.rc538934929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#discussion_r539358712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/vncdo/default.nix b/pkgs/tools/admin/vncdo/default.nix
> @@ -1,26 +1,26 @@
> [...]
>      twisted
>      pexpect
>      nose
>      ptyprocess
>    ];
>  
> -  doCheck = false;
> +  doCheck = !isPy27;

> Please remove that functionality or do not pass in pythonPackages.

No, do *not* pass in individual Python libraries and functions in the top-level. We pass in the package set for consistency.
