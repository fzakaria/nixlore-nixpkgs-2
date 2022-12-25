From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 25 Dec 2022 06:39:16 +0000
Message-ID: <207115.rc1056907523@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1056341492@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1056341492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1056907523
X-GitHub-Login: s1341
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

This has to match what is pulled from uname. So it must be nixos...
