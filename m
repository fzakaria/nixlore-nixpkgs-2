From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol: 0.5.2 -> 0.6.0
Date: Fri, 03 Dec 2021 23:33:35 +0000
Message-ID: <148095.rc762344236@nixpkgs.nixlore.dev>
In-Reply-To: <148095.patch.84b9af46cfc5@nixpkgs.nixlore.dev>
References: <148095@nixpkgs.nixlore.dev> <148095.patch.84b9af46cfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148095#discussion_r762344236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ddccontrol/default.nix b/pkgs/tools/misc/ddccontrol/default.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
>      newPath="${ddccontrol-db}/share/ddccontrol-db"
>      sed -i -e "s|$oldPath|$newPath|" configure.ac
>      sed -i -e "s/chmod 4711/chmod 0711/" src/ddcpci/Makefile*
> +    sed -i -e "s|/etc/|\$""{sysconfdir}/|" src/lib/Makefile*

I guess this is because of [this change](https://github.com/ddccontrol/ddccontrol/compare/0.5.2...0.5.3#diff-29e335769d1450c75f2c4f3b1efc179ee7a17c6f075b407396a62b2667a738ac)?

~~But I am confused, we fetch the source from git and that rightfully does not contain Makefile, only the sources for Automake.~~ **Edit:** Oh, it is an asterisk, not a double quote.

Also it might be better to use `substituteInPlace` as that will print a warning when the pattern no longer exists.

Finally, I believe files like these should not go to `/etc` at all but rather `${prefix}/lib`. Reading the appropriate [manpage](https://www.systutorials.com/docs/linux/man/5-modules-load.d/) confirms that so this is an upstream bug. (Though it does not particularly concern NixOS as we do not use these files.)
