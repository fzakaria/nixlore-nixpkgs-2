From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Wed, 09 Dec 2020 14:36:26 +0000
Message-ID: <106380.rc539357964@nixpkgs.nixlore.dev>
In-Reply-To: <106380.rc538934929@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev> <106380.rc538934929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#discussion_r539357964
X-GitHub-Login: evanjs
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

Not sure where the mixing is happening, but I'm fine with specifying the Python dependencies explicitly.
The hashes did not seem to change after I made the change, but now the expression is at least marginally cleaner.
