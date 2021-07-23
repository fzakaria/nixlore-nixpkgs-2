From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Fri, 23 Jul 2021 16:58:23 +0000
Message-ID: <130561.rc675707620@nixpkgs.nixlore.dev>
In-Reply-To: <130561.rc672345675@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.rc672345675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r675707620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  nodeEnv = import ../../../../development/node-packages/node-env.nix {
> +    inherit lib stdenv nodejs python2 pkgs runCommand writeTextFile;
> +    libtool = if stdenv.isDarwin then pkgs.darwin.cctools else null;
> +  };
> +
> +  # obtained using `node2nix --development`
> +  # `--lock` does not work due to https://github.com/svanderburg/node2nix/issues/247
> +  deltachatNodePackages = import ./node-packages.nix {

@Mic92 If my upstream PR https://github.com/deltachat/deltachat-desktop/pull/2314 is accepted, this can be reduced to about 4k. Do you think that's more acceptable?
