From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libAfterImage: fix compatibility with giflib 5
Date: Mon, 05 Sep 2022 18:31:46 +0000
Message-ID: <189675.rc963085611@nixpkgs.nixlore.dev>
In-Reply-To: <189675.rc962314900@nixpkgs.nixlore.dev>
References: <189675@nixpkgs.nixlore.dev> <189675.rc962314900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189675#discussion_r963085611
X-GitHub-Login: veprbl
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

I usually just select the `https://github.com/root-project/root/pull/11243` to get to PR
or `https://github.com/root-project/root/commit/e177a477b0be05ef139094be1e96a99ece06350a` to get to the commit (e.g. to see github username).
I agree that having clickable links in the code where possible is a good idea. In this PR, there is a clickable link to the upstream issue and the rest can be reached by following that.
