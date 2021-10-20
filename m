From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Wed, 20 Oct 2021 21:02:01 +0000
Message-ID: <142368.rc733143496@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733143496
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ codec2 ];
> +
> +  patchPhase = ''
> +    mkdir build
> +    ln -s $data build/lpcnet_191005_v1.0.tgz

The date stamp of the data file appears twice. This could be in a variable instead.
```suggestion
    ln -s $data build/lpcnet_${dataVersion}.tgz
```
