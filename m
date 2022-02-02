From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.29 -> 4.38
Date: Wed, 02 Feb 2022 11:34:20 +0000
Message-ID: <157102.rc797515869@nixpkgs.nixlore.dev>
In-Reply-To: <157102.rc795106184@nixpkgs.nixlore.dev>
References: <157102@nixpkgs.nixlore.dev> <157102.rc795106184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157102#discussion_r797515869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.38.nix b/pkgs/servers/softether/4.38.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildPhase = ''
> +      mkdir -p $out/bin
> +      sed -i \
> +          -e "/INSTALL_BINDIR=/s|/usr/bin|/bin|g" \
> +          -e "/_DIR=/s|/usr|${dataDir}|g" \
> +          -e "s|\$(INSTALL|$out/\$(INSTALL|g" \
> +          -e "/echo/s|echo $out/|echo |g" \
> +          Makefile

> do we need to follow this rule?

Yes. This is a nix file.

> I can't sure v4.38 is working incorrectly, so keep the old version.

Most people are probably using `softether`. Please test it and if it works, then it works. We don't need to keep two versions just in case  that something might be. You can always rollback or we fix issues in a few days.
