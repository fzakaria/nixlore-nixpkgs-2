From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libAfterImage: fix compatibility with giflib 5
Date: Mon, 05 Sep 2022 14:08:23 +0000
Message-ID: <189675.rc962945350@nixpkgs.nixlore.dev>
In-Reply-To: <189675.rc962314900@nixpkgs.nixlore.dev>
References: <189675@nixpkgs.nixlore.dev> <189675.rc962314900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189675#discussion_r962945350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libAfterImage/default.nix b/pkgs/development/libraries/libAfterImage/default.nix
> @@ -54,6 +54,13 @@ stdenv.mkDerivation {
>        # workaround '-p0' patchflags below.
>        stripLen = 1;
>      })
> +
> +    # fix https://github.com/root-project/root/issues/10990
> +    (fetchpatch {
> +      url = "https://github.com/root-project/root/pull/11243/commits/e177a477b0be05ef139094be1e96a99ece06350a.diff";

True, file ending does not matter. I moved the PR link into the comment because then you can just click on it and be where you want. If you click on the patch link then github redirects you to a link without the pull request.
