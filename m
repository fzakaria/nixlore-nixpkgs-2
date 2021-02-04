From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.multiline: init at 0.6.3
Date: Thu, 04 Feb 2021 14:36:42 +0000
Message-ID: <111914.rc570272671@nixpkgs.nixlore.dev>
In-Reply-To: <111914.patch.997e0a886316@nixpkgs.nixlore.dev>
References: <111914@nixpkgs.nixlore.dev> <111914.patch.997e0a886316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111914#discussion_r570272671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/weechat/scripts/945315bed4bc2beaf1e47f9b946ffe8f638f77fe/perl/multiline.pl";
> +    sha256 = "1smialb21ny7brhij4sbw46xvsmrdv6ig2da0ip63ga2afngwsy4";
> +  };
> +
> +  dontUnpack = true;
> +  prePatch = "cp $src multiline.pl";

```suggestion
  prePatch = ''
    cp $src/perl/multiline.pl multiline.pl
  '';
```
