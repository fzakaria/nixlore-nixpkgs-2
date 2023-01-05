From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 17:59:41 +0000
Message-ID: <207115.rc1062745944@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1056341492@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1056341492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062745944
X-GitHub-Login: benley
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

I suspect that nobody will want to use the nixos version of freeipa-client on ubuntu since there is a [native package available](https://packages.ubuntu.com/jammy/freeipa-client), but if that actually comes up we could make this overrideable in the derivation
