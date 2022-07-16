From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: Use disposable EROFS for store when writableStore = false
Date: Sat, 16 Jul 2022 22:37:13 +0000
Message-ID: <181746.rc922727932@nixpkgs.nixlore.dev>
In-Reply-To: <181746.patch.afc60d017b23@nixpkgs.nixlore.dev>
References: <181746@nixpkgs.nixlore.dev> <181746.patch.afc60d017b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181746#discussion_r922727932
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/includes-to-excludes.py b/nixos/modules/virtualisation/includes-to-excludes.py
> @@ -0,0 +1,70 @@
> [...]
> +            else:
> +                letters[item[0]] = [item[1:]]
> +
> +    if len(letters) == 0:
> +        s += matchEnd
> +    else:
> +        s += "[^"
> +        for letter in letters:

`s += ''.join(letters)`
