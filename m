From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol: 0.5.2 -> 0.6.0
Date: Thu, 09 Dec 2021 12:23:39 +0000
Message-ID: <148095.rc765738569@nixpkgs.nixlore.dev>
In-Reply-To: <148095.rc762344236@nixpkgs.nixlore.dev>
References: <148095@nixpkgs.nixlore.dev> <148095.rc762344236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148095#discussion_r765738569
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ddccontrol/default.nix b/pkgs/tools/misc/ddccontrol/default.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
>      newPath="${ddccontrol-db}/share/ddccontrol-db"
>      sed -i -e "s|$oldPath|$newPath|" configure.ac
>      sed -i -e "s/chmod 4711/chmod 0711/" src/ddcpci/Makefile*
> +    sed -i -e "s|/etc/|\$""{sysconfdir}/|" src/lib/Makefile*

Yes basically I wanted `make install` to work.
I changed the `sed` commands to `substituteInPlace` - good idea.
