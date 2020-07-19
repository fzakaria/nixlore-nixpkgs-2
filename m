From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 15:33:21 +0000
Message-ID: <93450.rc456922589@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc456919143@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc456919143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456922589
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -6,37 +6,97 @@ let
> [...]
> +    };
> +  };
> +  toMediaDirectory = d: "<directory location=\"${d.path}\" mode=\"inotify\" recursive=\"${optionYesNo d.recursive}\" hidden-files=\"${optionYesNo d.hidden-files}\" />\n";
> 
> -  mtConf = pkgs.writeText "config.xml" ''
> -  <?xml version="1.0" encoding="UTF-8"?>
> -  <config version="2" xmlns="http://mediatomb.cc/config/2" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://mediatomb.cc/config/2 http://mediatomb.cc/config/2.xsd">
> +  transcodingConfig = if cfg.transcoding then with pkgs; ''

Well, as far as I could tell, they don't provide one. The new gerbera cli
provide the means to generate one though but that hardcodes values... (thus not
working for nixos's case).

So I think continuing that way is fine. The benefit from doing this ourselves
allows to be consistent between what the user declares and the generated
configuration.

We can also benefit from nix's laziness (like I did when fixing the transcoding
option, if we don't activate it here, the default, we don't actually pull vlc
or ffmpeg ;)

The only drawback I see continuing that way is well maintenance here ¯\_(ツ)_/¯ (which should not be that much of a problem if we continue maintaining this with tests, maybe ;)
