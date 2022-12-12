From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Mon, 12 Dec 2022 07:00:50 +0000
Message-ID: <202175.rc1045462614@nixpkgs.nixlore.dev>
In-Reply-To: <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev> <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#discussion_r1045462614
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,29 +1,43 @@
> [...]
> -    i686-linux = fetchurl {
> -      url = "https://github.com/ramboxapp/community-edition/releases/download/${version}/Rambox-${version}-linux-i386.AppImage";
> -      sha256 = "13wiciyshyrabq2mvnssl2d6svia1kdvwx3dl26249iyif96xxvq";
> -    };
> -  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
> +    # CE uses rambox-<version>, Pro uses rambox

Also I guess we don't need this comment anymore :-)

```suggestion
```
