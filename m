From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Fri, 23 Dec 2022 13:24:10 +0000
Message-ID: <207115.rc1056341492@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1056341492
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    libunistring libverto systemd bind libpwquality jansson
> +  ] ++ pythonInputs;
> +
> +  postPatch = ''
> +    patchShebangs makeapi makeaci install/ui/util
> +
> +    substituteInPlace ipaplatform/setup.py \
> +      --replace 'ipaplatform.debian' 'ipaplatform.nixos'

Personally I prefer that all things built from nixpkgs identify themselves as from nixpkgs and not from nixos. (There are already NixOS spin-offs.)
