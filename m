From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xprompt: init at 2.5.0
Date: Fri, 08 Jul 2022 01:21:32 +0000
Message-ID: <180271.rc916385945@nixpkgs.nixlore.dev>
In-Reply-To: <180271.patch.234be397d653@nixpkgs.nixlore.dev>
References: <180271@nixpkgs.nixlore.dev> <180271.patch.234be397d653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180271#discussion_r916385945
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xprompt/default.nix b/pkgs/tools/X11/xprompt/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libXft
> +    libXinerama
> +  ];
> +
> +  postPatch = with lib;
> +    let
> +      configFile =
> +        if isDerivation conf || builtins.isPath conf

I suggest to use `lib.isDerivation` directly here.
