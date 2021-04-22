From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libungif: remove in favour of giflib
Date: Thu, 22 Apr 2021 12:51:11 +0000
Message-ID: <118934.rc618371382@nixpkgs.nixlore.dev>
In-Reply-To: <118934.rc610911190@nixpkgs.nixlore.dev>
References: <118934@nixpkgs.nixlore.dev> <118934.rc610911190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118934#discussion_r618371382
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/4.1.2.nix b/pkgs/development/ocaml-modules/camlimages/4.1.2.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    omake install
> +  '';
> +
> +  meta = with lib; {
> +    branch = "4.0";

Oh, I'm sorry.  `branch` is a standard meta attribute.  Quoting the [manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-branch):

> Used to specify that a package is not going to receive updates that are not in this branch; for example, Linux kernel 3.0 is supposed to be updated to 3.0.X, not 3.1.

But I should have changed it to "4.1.2", since that's the last version we can use with OCaml 4.01.
