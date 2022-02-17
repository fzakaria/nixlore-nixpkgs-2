From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: jdk improvements
Date: Thu, 17 Feb 2022 14:45:09 +0000
Message-ID: <158640.rc809126471@nixpkgs.nixlore.dev>
In-Reply-To: <158640.patch.c72b0cdab845@nixpkgs.nixlore.dev>
References: <158640@nixpkgs.nixlore.dev> <158640.patch.c72b0cdab845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158640#discussion_r809126471
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -82,10 +82,10 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>          libnotify
>        ] ++ extraLdPath)}" \
>        ${lib.concatStringsSep " " extraWrapperArgs} \
> -      --set JDK_HOME "$jdk" \

Doesn't this mean jetbrains will always pick up a JDK_HOME if set?

I think that's not desired. jetbrains should runwith whatever SDK it is shipped with (that's guaranteed to be compatible)
