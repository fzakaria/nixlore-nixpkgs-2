From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 26 Oct 2021 19:31:38 +0000
Message-ID: <142850.rc736856250@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602620@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r736856250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      coreutils
> +      autoPatchelfHook
> +      completionsHook
> +    ];
> +  src =
> +    let
> +      asset = assets."${system}";
> +    in

Other derivations duplicate the platforms list. Not sure what is the better way to go tbh. Can't we dedupe meta.platforms and move the selection fully into let in?
