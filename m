From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Mon, 21 Mar 2022 16:47:41 +0000
Message-ID: <155044.c1074144688@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1074144688
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it correct that the intended purpose of programs.xwayland.package (and in general the programs.xxx.package) is to replace the xwayland attribute on NixOS systems?

No, the module is not overriding the `pkgs.xwayland` attribute.
This could be done with an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays), but it's not recommended because it will cause many packages to be rebuilt.

The new package is simply being added to `environment.systemPackages`, which is a list of derivations to be symlinked into the system profile. So, when typing `xwayland`, the patched xwayland will start, but `gdm` keeps starting the original one because it has a hardcoded reference to it.
