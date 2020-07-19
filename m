From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 16:04:50 +0000
Message-ID: <93450.rc456925733@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc456919143@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc456919143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456925733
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

Note that, as another example, I also leveraged nix's laziness here to stop completely the configuration file generation if the user enables customCfg (which as far as I understood it was not the case before ;).
