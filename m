From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 15:01:38 +0000
Message-ID: <93450.rc456919143@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456919143
X-GitHub-Login: aanderse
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

It has been too many years since I have used `mediatomb` to recall all the details, but would it be better for us to do xml substitutions on the configuration file provided by upstream instead of generating our own? I'm not sure what the right answer is here but would like to hear your thoughts.
