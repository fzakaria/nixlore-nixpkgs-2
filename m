From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: init at 2020.1.1991450
Date: Thu, 20 Aug 2020 20:52:59 +0000
Message-ID: <95103.rc474265990@nixpkgs.nixlore.dev>
In-Reply-To: <95103.patch.4e9bc8fd24d9@nixpkgs.nixlore.dev>
References: <95103@nixpkgs.nixlore.dev> <95103.patch.4e9bc8fd24d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95103#discussion_r474265990
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp p4 p4broker p4d p4p $out/bin
> +
> +    for f in $out/bin/*; do
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f
> +    done

Can you use `autoPatchelfHook` instead?
