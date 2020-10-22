From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon: Screenbrightness change does not work
Date: Thu, 22 Oct 2020 13:51:43 +0000
Message-ID: <101128.c714509074@nixpkgs.nixlore.dev>
In-Reply-To: <101128@nixpkgs.nixlore.dev>
References: <101128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101128#issuecomment-714509074
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that is in fact the issue. From looking at https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/cinnamon/cinnamon-settings-daemon/csd-backlight-helper-fix.patch it should for sure be there. 

From looking at https://github.com/linuxmint/cinnamon-settings-daemon/blob/4.6.4/plugins/power/Makefile.am#L98, I think because libgudev is not in buildInputs (this is a guess), it was never compiled.
