From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 18:01:16 +0000
Message-ID: <93450.rc501206992@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500953959@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500953959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r501206992
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -6,37 +6,97 @@ let
> [...]
> +  };
> +  toMediaDirectory = d: "<directory location=\"${d.path}\" mode=\"inotify\" recursive=\"${optionYesNo d.recursive}\" hidden-files=\"${optionYesNo d.hidden-files}\" />\n";
> 
> -  mtConf = pkgs.writeText "config.xml" ''
> -  <?xml version="1.0" encoding="UTF-8"?>
> -  <config version="2" xmlns="http://mediatomb.cc/config/2" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://mediatomb.cc/config/2 http://mediatomb.cc/config/2.xsd">
> +  transcodingConfig = if cfg.transcoding then with pkgs; ''
> + <transcoding enabled="yes">

yeah, my bad. I should have looked again at my existing code with my new knowledge prior to pinging you, sorry about that.
