From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 19:40:49 +0000
Message-ID: <188035.rc953044898@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082745331@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082745331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953044898
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +        '';
> +
> +        doCheck = attrs.doCheck or true;
> +        checkPhase = attrs.checkPhase or ''
> +          runHook preCheck
> +
> +          for pkg in $(getGoDirs test); do
> +            buildGoDir test $checkFlags "$pkg"

needs the changes from 89864413b28a787ee61e46a7ff510587eb041e32 and 64e6cc1a1d5fc565f2f503b7b6347f6641ff2610
