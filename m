From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 12:51:03 +0000
Message-ID: <124866.rc641934948@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641934948
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +     Type: eachSystem :: [string] -> (attrset -> attrset)
> +
> +     Example:
> +       eachSystem ["x86_64-linux"] (pkgs: { hello = 42; })
> +       => { hello = { x86_64-linux = 42; }; }
> +  */
> +  eachSystem = systems: f:

unrelated but flake-utils has a defaultSystems / allSystems we can pass on to eachSystem: does nixpkgs have an equivalent ?
