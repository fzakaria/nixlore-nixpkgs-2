From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 17:40:11 +0000
Message-ID: <207115.rc1062728318@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1056341492@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1056341492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062728318
X-GitHub-Login: Mindavi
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

What if someone installs this on non-nixos with nix, like ubuntu?
