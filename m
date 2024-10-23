From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortigui: init at 0.9.8-1
Date: Wed, 23 Oct 2024 07:09:45 +0000
Message-ID: <214308.rc1812021127@nixpkgs.nixlore.dev>
In-Reply-To: <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
References: <214308@nixpkgs.nixlore.dev> <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214308#discussion_r1812021127
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/openfortigui/default.nix b/pkgs/applications/networking/openfortigui/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +        cd openfortigui
> +        git submodule init
> +        git submodule update
> +    '';
> +
> +    buildPhase = ''
> +        qmake
> +        make -j4

```suggestion
        make -j$NIX_BUILD_CORES
```
