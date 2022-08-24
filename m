From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 01:52:29 +0000
Message-ID: <188035.rc953249644@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953044898@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953044898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953249644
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

Also 5b76f42372dd0784d5661626c8ce23a7bea9ccfd which is in staging.
