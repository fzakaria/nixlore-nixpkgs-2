From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify: 2.0.21 -> 2.1.0
Date: Fri, 01 Oct 2021 15:45:27 +0000
Message-ID: <140139.rc720356013@nixpkgs.nixlore.dev>
In-Reply-To: <140139.patch.920474b7f775@nixpkgs.nixlore.dev>
References: <140139@nixpkgs.nixlore.dev> <140139.patch.920474b7f775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140139#discussion_r720356013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
> @@ -10,16 +10,52 @@ yarn2nix-moretea.mkYarnPackage rec {
> [...]
> +      rev = "v${version}";
> +      sha256 = import ./source-sha.nix;
> +    };
> +    postPatch = ''
> +      substituteInPlace ui/yarn.lock \
> +        --replace \
> +          "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001237.tgz" \
> +          "https___registry.npmjs.org_caniuse_lite___caniuse_lite_1.0.30001237.tgz"

I'm not sure I understood what's the cause for this issue, but perhaps it should be reported to `yarn2nix` project or to `yarn`?
