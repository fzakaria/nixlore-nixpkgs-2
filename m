From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: set QT_PLUGIN_PATH and QML2_IMPORT_PATH when enabled
Date: Mon, 16 Jan 2023 01:32:58 +0000
Message-ID: <211003.c1383335447@nixpkgs.nixlore.dev>
In-Reply-To: <211003@nixpkgs.nixlore.dev>
References: <211003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211003#issuecomment-1383335447
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The path should actually be added to `environment.profileRelativeSessionVariables`, so that plugins installed in user profiles also works. But I was reluctant to do this as it introduces much impurities to nixos. Hope someone could come up with a better idea.

Yeah I originally had written this to set the values directly from the packages to `"${drv}/${qt.qtbase.qtPluginPath}"` to `QT_PLUGIN_PATH`, but many other NixOS modules seemed to set stuff like that var to `/run/current-system/sw`. And setting it like this would make it work better for config switches without having to relog/reboot so I changed it to this before opening the PR

Also qt5 was already pulling from `PATH` impurely to search `/run/current-system/sw` (and that seems to have been the only reason qt5 styles were ever applied to begin with)

Those issues aside, I do not feel strongly if you or anyone else has a better idea to implement this or would prefer something else
