From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 21:09:17 +0000
Message-ID: <222537.rc1145411262@nixpkgs.nixlore.dev>
In-Reply-To: <222537.patch.4e637df751af@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.patch.4e637df751af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1145411262
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgourou/default.nix b/pkgs/development/libraries/libgourou/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postPatch = ''
> +    patchShebangs scripts/setup.sh
> +  '';
> +
> +  configurePhase = ''
> +    mkdir lib
> +    ln -s ${updfparser}/lib lib/updfparser
> +  '';

Does something like this works instead?
```suggestion
  makeFlags = [
    "UPDFPARSERLIB=${updfparser}/lib"
  ];
```
