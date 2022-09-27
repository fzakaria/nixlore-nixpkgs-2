From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxtools: init at 1.1.3
Date: Tue, 27 Sep 2022 08:51:52 +0000
Message-ID: <192972.rc980960242@nixpkgs.nixlore.dev>
In-Reply-To: <192972.patch.9cf49ea910dc@nixpkgs.nixlore.dev>
References: <192972@nixpkgs.nixlore.dev> <192972.patch.9cf49ea910dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192972#discussion_r980960242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oxtools/default.nix b/pkgs/os-specific/linux/oxtools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace lib/0xtools/proc.py \
> +      --replace /usr/include/asm/unistd_64.h ${glibc.dev}/include/asm/unistd_64.h
> +  '';
> +
> +  propagatedBuildInputs = [ python3 ];

Why do we propagate python3? Is it required at runtime? If so I'd rather would like to wrap it since propagate should be used carefully outside of pythonPackages.

Otherwise LGTM.
